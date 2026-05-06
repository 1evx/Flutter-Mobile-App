
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:folks_management/models/activity.dart';

class OrganizerSpeech{
  final String speechID;
  final String image;
  final String title;
  final String location;
  final Timestamp hostDate;
  final String? recording;
  final String status;

  OrganizerSpeech({
    required this.image,
    required this.speechID,
    required this.title,
    required this.hostDate,
    required this.recording,
    required this.status,
    required this.location,
  });

  // Factory constructor to create a ProjectWithSpeeches object from Firestore document
  factory OrganizerSpeech.fromFirestore(
      DocumentSnapshot projectDoc) {
    Map<String, dynamic> data = projectDoc.data() as Map<String, dynamic>;
    return OrganizerSpeech(
      image: data['image'] ?? '',
      speechID: data['speechID'] ?? '',
      title: data['title'] ?? '',
      hostDate: data['hostDate'],
      recording: data['recording'],
      status: data['status'],
      location: data['location'],
    );
  }

  // Method to convert ProjectWithSpeeches to JSON for Firestore
  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'speechID': speechID,
      'title': title,
      'hostDate': hostDate,
      'recording': recording,
      'status': status,
      'location': location,
    };
  }

}
