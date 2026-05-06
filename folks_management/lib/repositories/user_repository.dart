import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:folks_management/constants/collections.dart';
import 'package:image_picker/image_picker.dart';
import 'package:folks_management/models/organizer.dart';

class UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<Organizer?> fetchOrganizer(String organizerID) async {
    try {
      DocumentSnapshot doc =
          await organizerCollection.doc(organizerID).get();

      Organizer organizer = Organizer.fromFirestore(doc);

      return organizer;
    } catch (e) {
      print('Error fetching organizer: $e');
      throw e;
    }
  }

  // Fetch user data from Firestore
  Future<void> updateUserData(String uid, Map<String, dynamic> data,
      XFile? imageFile, XFile? ssmPdfFile) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception('No user is currently signed in.');
      }

      // Check if email has changed
      if (data.containsKey('email') && data['email'] != user.email) {
        await user.verifyBeforeUpdateEmail(data['email']);
      }

      if (imageFile != null) {
        String fileName =
            'organizers/$uid/profile_${DateTime.now().millisecondsSinceEpoch}.png';
        Reference storageRef = _storage.ref().child(fileName);
        UploadTask uploadTask = storageRef.putFile(File(imageFile.path));
        TaskSnapshot taskSnapshot = await uploadTask;

        // Get download URL
        String downloadUrl = await taskSnapshot.ref.getDownloadURL();

        // Update the data map with the image URL
        data['profileImage'] = downloadUrl;
      }
      String? ssmUrl;
      if (ssmPdfFile != null) {
        try {
          String fileName =
              'ssm/${user.uid}_${DateTime.now().millisecondsSinceEpoch}.pdf';
          Reference storageRef = FirebaseStorage.instance.ref().child(fileName);
          UploadTask uploadTask = storageRef.putFile(File(ssmPdfFile.path));
          TaskSnapshot taskSnapshot = await uploadTask;
          ssmUrl = await taskSnapshot.ref.getDownloadURL();
          data['ssmURL'] = ssmUrl;
        } catch (e) {
          print('Error uploading SSM PDF: $e');
        }
      }
      await organizerCollection.doc(uid).update(data);

      // Update the organizer name in all matching events and speeches
      if (data.containsKey('organizationName')) {
        // Update events collection
        QuerySnapshot eventsSnapshot = await _firestore
            .collection(eventSubCollection)
            .where('organizerID', isEqualTo: uid)
            .get();

        for (var doc in eventsSnapshot.docs) {
          await doc.reference.update({'organizer': data['organizationName']});
        }

        // Update speeches collection
        QuerySnapshot speechesSnapshot = await _firestore
            .collection(speechSubCollection)
            .where('organizerID', isEqualTo: uid)
            .get();

        for (var doc in speechesSnapshot.docs) {
          await doc.reference.update({'organizer': data['organizationName']});
        }
      }
    } catch (e) {
      print('Error updating user data: $e');
      throw e;
    }
  }
}
