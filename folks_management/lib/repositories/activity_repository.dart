import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:folks_management/constants/collections.dart';
import 'package:folks_management/models/organizer_project.dart';
import 'package:folks_management/models/organizer_speech.dart';
import 'package:folks_management/models/project.dart';
import 'package:image_picker/image_picker.dart';
import 'package:folks_management/models/activity.dart';
import 'package:folks_management/models/speech.dart';
import 'package:folks_management/models/tag.dart';
import 'package:folks_management/models/user.dart';

class ActivityRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<List<OrganizerProject>> fetchAllProjectsByOrganizer(
      String organizerID) async {
    List<OrganizerProject> projects = [];
    try {
      QuerySnapshot projectSnapshot = await organizerCollection
          .doc(organizerID)
          .collection(eventSubCollection)
          .where('status', isEqualTo: 'active')
          .get();

      projects = projectSnapshot.docs
          .map((doc) => OrganizerProject.fromFirestore(doc))
          .toList();
      return projects;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<OrganizerSpeech>> fetchAllSpeechesByOrganizer(
      String organizerID) async {
    List<OrganizerSpeech> speeches = [];
    try {
      QuerySnapshot speechSnapshot = await organizerCollection
          .doc(organizerID)
          .collection(speechSubCollection)
          .where('status', isEqualTo: 'active')
          .get();
      speeches = speechSnapshot.docs
          .map((doc) => OrganizerSpeech.fromFirestore(doc))
          .toList();
      return speeches;
    } catch (e) {
      print('Error fetching speeches: $e');
      rethrow;
    }
  }

  Future<List<User>> fetchAttendeesByProjectID(String projectID) async {
    List<User> users = [];
    try {
      // Fetch all user documents
      QuerySnapshot usersSnapshot = await userCollection.get();

      for (DocumentSnapshot userDoc in usersSnapshot.docs) {
        // Fetch the participations subcollection for this user
        QuerySnapshot participationsSnapshot = await userDoc.reference
            .collection(participationSubCollection)
            .where('activityID', isEqualTo: projectID)
            .get();

        // If the user has participated in the project, add the user to the list
        if (participationsSnapshot.docs.isNotEmpty) {
          users.add(User.fromFirestore(userDoc));
        }
      }

      return users;
    } catch (e) {
      print('Error fetching attendees: $e');
      rethrow;
    }
  }

  Future<Project> fetchProjectByID(String projectID) async {
    try {
      DocumentSnapshot doc =
          await eventCollection.doc(projectID).get();
      print('test1');
      if (doc.exists) {
        return Project.fromFirestore(doc);
      } else {
        throw Exception('Project not found');
      }
    } catch (e) {
      print('Error fetching Project: $e');
      rethrow;
    }
  }

  Future<Speech> fetchSpeechByID(String speechID) async {
    try {
      DocumentSnapshot doc =
          await speechCollection.doc(speechID).get();

      if (doc.exists) {
        return Speech.fromFirestore(doc);
      } else {
        throw Exception('Speech not found');
      }
    } catch (e) {
      print('Error fetching Speech: $e');
      rethrow;
    }
  }

  Future<void> uploadRecording(
      XFile? video, String speechID, String organizerID) async {
    try {
      if (video == null) {
        throw Exception('No video selected');
      }

      String fileName =
          'recordings/$speechID/${DateTime.now().millisecondsSinceEpoch}.mp4';
      Reference storageRef = FirebaseStorage.instance.ref().child(fileName);
      UploadTask uploadTask = storageRef.putFile(File(video.path));
      TaskSnapshot taskSnapshot = await uploadTask;

      String downloadUrl = await taskSnapshot.ref.getDownloadURL();

      // Update the recording field in the main Speeches collection
      await _firestore
          .collection(speechSubCollection)
          .doc(speechID)
          .update({'recording': downloadUrl});

      // Update the recording field in the Organizer's speech subcollection
      await organizerCollection
          .doc(organizerID)
          .collection(speechSubCollection)
          .doc(speechID)
          .update({'recording': downloadUrl});
    } catch (e) {
      throw Exception('Error uploading Recording: $e');
    }
  }

  Future<List<Activity>> fetchAllActivities(String organizerID) async {
    List<Activity> activities = [];
    try {
      QuerySnapshot projectSnapshot = await _firestore
          .collection(eventSubCollection)
          .where('organizerID', isEqualTo: organizerID)
          .where('status', isEqualTo: 'active')
          .get();

      activities.addAll(projectSnapshot.docs
          .map((doc) => Project.fromFirestore(doc))
          .toList());

      QuerySnapshot speechSnapshot = await _firestore
          .collection(speechSubCollection)
          .where('organizerID', isEqualTo: organizerID)
          .where('status', isEqualTo: 'active')
          .get();

      activities.addAll(
          speechSnapshot.docs.map((doc) => Speech.fromFirestore(doc)).toList());

      return activities;
    } catch (e) {
      print('Error fetching activities: $e');
      rethrow;
    }
  }

  Future<List<Tag>> fetchAllTags() async {
    try {
      QuerySnapshot snapshot = await tagCollection.get();

      return snapshot.docs.map((doc) => Tag.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error fetching tags: $e');
      rethrow;
    }
  }

  Future<void> addTag(String tagName) async {
    try {
      FirebaseFirestore _firestore = FirebaseFirestore.instance;

      DocumentReference docRef = tagCollection.doc();

      // Create the tag data
      Map<String, dynamic> tagData = {
        'tagID': docRef.id,
        'name': tagName,
      };

      // Set the document with the tag data
      await docRef.set(tagData);

      print('Tag added successfully with ID: ${docRef.id}');
    } catch (e) {
      print('Error adding tag: $e');
      rethrow;
    }
  }

  Future<void> addProject(String organizerID, String organizerName,
      Map<String, dynamic> data, XFile? imageFile) async {
    DocumentReference docRef;
    try {
      if (imageFile != null) {
        String fileName =
            'projects/$organizerID/project_${DateTime.now().millisecondsSinceEpoch}.png';
        Reference storageRef = _storage.ref().child(fileName);
        UploadTask uploadTask = storageRef.putFile(File(imageFile.path));
        TaskSnapshot taskSnapshot = await uploadTask;

        // Get download URL
        String downloadUrl = await taskSnapshot.ref.getDownloadURL();

        data['image'] = downloadUrl;
        data['organizerID'] = organizerID;
        data['organizer'] = organizerName;

        // Create a new document in the posts collection
        docRef = await eventCollection.add(data);

        // Update the document with the document ID as the bookmarkID
        await docRef.update({
          'eventID': docRef.id,
        });

        // Prepare the subset of fields for the Organizer's events subcollection
        Map<String, dynamic> organizerEventData = {
          'eventID': docRef.id,
          'hostDate': data['hostDate'],
          'image': downloadUrl,
          'location': data['location'],
          'status': data['status'],
          'title': data['title'],
        };

        // Add the event data to the Organizer's events subcollection
        await organizerCollection
            .doc(organizerID)
            .collection(eventSubCollection)
            .doc(docRef.id) // Use the same eventID
            .set(organizerEventData);
      }
    } catch (e) {
      throw Exception('Error adding project: $e');
    }
  }

  Future<void> addSpeech(String organizerID, String organizerName,
      Map<String, dynamic> data, XFile? imageFile) async {
    DocumentReference docRef;
    try {
      if (imageFile != null) {
        String fileName =
            'speeches/$organizerID/speech_${DateTime.now().millisecondsSinceEpoch}.png';
        Reference storageRef = _storage.ref().child(fileName);
        UploadTask uploadTask = storageRef.putFile(File(imageFile.path));
        TaskSnapshot taskSnapshot = await uploadTask;

        // Get download URL
        String downloadUrl = await taskSnapshot.ref.getDownloadURL();

        data['image'] = downloadUrl;
        data['organizerID'] = organizerID;
        data['organizer'] = organizerName;

        // Create a new document in the speeches collection
        docRef = await speechCollection.add(data);

        // Update the document with the document ID as the speechID
        await docRef.update({
          'speechID': docRef.id,
        });

        // Prepare the subset of fields for the Organizer's speeches subcollection
        Map<String, dynamic> organizerSpeechData = {
          'speechID': docRef.id,
          'hostDate': data['hostDate'],
          'image': downloadUrl,
          'location': data['location'],
          'status': data['status'],
          'recording': data['recording'],
          'title': data['title'],
        };

        // Add the event data to the Organizer's speeches subcollection
        await organizerCollection
            .doc(organizerID)
            .collection(speechSubCollection)
            .doc(docRef.id) // Use the same eventID
            .set(organizerSpeechData);
      }
    } catch (e) {
      throw Exception('Error adding speech: $e');
    }
  }

  Future<void> updateProject(
      Map<String, dynamic> data, XFile? imageFile, String organizerID) async {
    final projectID = data['projectID'];
    try {
      // Handle image upload if a new image is provided
      if (imageFile != null) {
        String fileName =
            'projects/$projectID/project_${DateTime.now().millisecondsSinceEpoch}.png';
        Reference storageRef = FirebaseStorage.instance.ref().child(fileName);
        UploadTask uploadTask = storageRef.putFile(File(imageFile.path));
        TaskSnapshot taskSnapshot = await uploadTask;

        // Get download URL for the new image
        String downloadUrl = await taskSnapshot.ref.getDownloadURL();

        // Update the image field in the data map
        data['image'] = downloadUrl;
      }
      WriteBatch batch = _firestore.batch();
      DocumentReference projectRef =
          eventCollection.doc(projectID);
      batch.update(projectRef, data);
      // Update the main events collection
      await eventCollection.doc(projectID).update(data);

        QuerySnapshot snapshot = await _firestore
        //await speechDoc.reference
            .collection(speechSubCollection)
            .where('eventID', isEqualTo: projectID)
            .get();

        for (DocumentSnapshot participationDoc in snapshot.docs) {
          batch.update(participationDoc.reference, {
            'eventName': data['title'],
          });
        }
      DocumentReference organizerProjectRef = organizerCollection
          .doc(organizerID)
          .collection(eventSubCollection)
          .doc(projectID);

      batch.update(organizerProjectRef, {
        'hostDate': data['hostDate'],
        if(imageFile != null) 'image': data['image'],
        'location': data['location'],
        'title': data['title'],
      });

      QuerySnapshot usersSnapshot = await userCollection.get();

      for (DocumentSnapshot userDoc in usersSnapshot.docs) {
        // Update participations subcollection
        QuerySnapshot participationSnapshot = await userDoc.reference
            .collection(participationSubCollection)
            .where('activityID', isEqualTo: projectID)
            .get();

        for (DocumentSnapshot participationDoc in participationSnapshot.docs) {
          batch.update(participationDoc.reference, {
            'hostDate': data['hostDate'],
            if(imageFile != null) 'image': data['image'],
            'location': data['location'],
            'title': data['title'],
          });
        }
      }
      // Commit the batch write
      await batch.commit();
    } catch (e) {
      throw Exception('Error updating project: $e');
    }
  }

  Future<void> updateSpeech(
      Map<String, dynamic> data, XFile? imageFile, String organizerID) async {
    final speechID = data['speechID'];
    
    try {
      if (imageFile != null) {
        String fileName =
            'projects/$speechID/project_${DateTime.now().millisecondsSinceEpoch}.png';
        Reference storageRef = _storage.ref().child(fileName);
        UploadTask uploadTask = storageRef.putFile(File(imageFile.path));
        TaskSnapshot taskSnapshot = await uploadTask;

        // Get download URL
        String downloadUrl = await taskSnapshot.ref.getDownloadURL();

        data['image'] = downloadUrl;
      }

      WriteBatch batch = _firestore.batch();
      DocumentReference speechRef =
          speechCollection.doc(speechID);
      batch.update(speechRef, data);

      DocumentReference organizerSpeechRef = organizerCollection
          .doc(organizerID)
          .collection(speechSubCollection)
          .doc(speechID);

      batch.update(organizerSpeechRef, {
        'hostDate': data['hostDate'],
        if(imageFile != null) 'image': data['image'],
        'location': data['location'],
        'title': data['title'],
      });

      QuerySnapshot usersSnapshot = await userCollection.get();

      for (DocumentSnapshot userDoc in usersSnapshot.docs) {
        // Update participations subcollection
        QuerySnapshot participationSnapshot = await userDoc.reference
            .collection(participationSubCollection)
            .where('activityID', isEqualTo: speechID)
            .get();

        for (DocumentSnapshot participationDoc in participationSnapshot.docs) {
          batch.update(participationDoc.reference, {
            'hostDate': data['hostDate'],
            if(imageFile != null) 'image': data['image'],
            'location': data['location'],
            'title': data['title'],
          });
        }
      }

      // Commit the batch write
      await batch.commit();
    } catch (e) {
      throw Exception('Error updating speech: $e');
    }
  }

  Future<void> deleteProject(String projectID, String organizerID) async {
    try {
      WriteBatch batch = _firestore.batch();

      DocumentReference docRef = eventCollection.doc(projectID);

      batch.update(docRef, {'status': 'inactive'});

      DocumentReference organizerProjectRef = organizerCollection
          .doc(organizerID)
          .collection(eventSubCollection)
          .doc(projectID);

      batch.update(organizerProjectRef, {'status': 'inactive'});

      // Commit the batch write
      await batch.commit();
    } catch (e) {
      throw Exception('Error Deleting project: $e');
    }
  }

  Future<void> deleteSpeech(String speechID, String organizerID) async {
    try {
      WriteBatch batch = _firestore.batch();

      DocumentReference docRef =
          speechCollection.doc(speechID);

      batch.update(docRef, {'status': 'inactive'});

      DocumentReference organizerSpeechRef = organizerCollection
          .doc(organizerID)
          .collection(speechSubCollection)
          .doc(speechID);

      batch.update(organizerSpeechRef, {'status': 'inactive'});

      // Commit the batch write
      await batch.commit();
    } catch (e) {
      throw Exception('Error Deleting Speech: $e');
    }
  }

  Future<Map<String, int>> fetchProjectsStats(String organizerID) async {
    try {
      QuerySnapshot snapshot = await organizerCollection
          .doc(organizerID)
          .collection(eventSubCollection)
          .where('hostDate', isGreaterThan: Timestamp.now())
          .get();

      List<OrganizerProject> ongoingProjects =
          snapshot.docs.map((doc) => OrganizerProject.fromFirestore(doc)).toList();

      QuerySnapshot completedProjectSnapshot = await organizerCollection
          .doc(organizerID)
          .collection(eventSubCollection)
          .where('hostDate', isLessThanOrEqualTo: Timestamp.now())
          .get();

      List<OrganizerProject> completedProjects = completedProjectSnapshot.docs
          .map((doc) => OrganizerProject.fromFirestore(doc))
          .toList();

      return {
        'ongoingProjects': ongoingProjects.length,
        'completedProjects': completedProjects.length,
      };
    } catch (e) {
      print('Error fetching ongoing projects: $e');
      rethrow;
    }
  }

  Future<Map<String, int>> fetchSpeechesStats(String organizerID) async {
    try {
      QuerySnapshot snapshot = await organizerCollection
          .doc(organizerID)
          .collection(speechSubCollection)
          .where('hostDate', isGreaterThan: Timestamp.now())
          .get();

      List<OrganizerSpeech> ongoingSpeeches =
          snapshot.docs.map((doc) => OrganizerSpeech.fromFirestore(doc)).toList();

      QuerySnapshot completedSpeechSnapshot = await organizerCollection
          .doc(organizerID)
          .collection(speechSubCollection)
          .where('hostDate', isLessThanOrEqualTo: Timestamp.now())
          .get();

      List<OrganizerSpeech> completedSpeeches = completedSpeechSnapshot.docs
          .map((doc) => OrganizerSpeech.fromFirestore(doc))
          .toList();

      return {
        'ongoingSpeeches': ongoingSpeeches.length,
        'completedSpeeches': completedSpeeches.length,
      };
    } catch (e) {
      print('Error fetching Speeches Stats: $e');
      rethrow;
    }
  }

  Future<int> fetchParticipationStats(String organizerID) async {
    FirebaseFirestore _firestore = FirebaseFirestore.instance;
    int participantCount = 0;

    try {
      QuerySnapshot participationSnapshot = await _firestore
          .collectionGroup(participationSubCollection)
          .where('organizerID', isEqualTo: organizerID)
          .get();

      participantCount = participationSnapshot.size;

      return participantCount;
    } catch (e) {
      print('Error finding participants: $e');
      return 0;
    }
  }
}
