
import 'package:cloud_firestore/cloud_firestore.dart';

class OrganizerProject {
  final String eventID;
  final String image;
  final String title;
  final String location;
  final Timestamp hostDate;
  final String status;

  OrganizerProject({
    required this.image,
    required this.eventID,
    required this.title,
    required this.hostDate,
    required this.status,
    required this.location,
  });

  // Factory constructor to create a ProjectWithSpeeches object from Firestore document
  factory OrganizerProject.fromFirestore(
      DocumentSnapshot projectDoc) {
    Map<String, dynamic> data = projectDoc.data() as Map<String, dynamic>;
    return OrganizerProject(
      image: data['image'] ?? '',
      eventID: data['eventID'] ?? '',
      title: data['title'] ?? '',
      hostDate: data['hostDate'],
      status: data['status'],
      location: data['location'],
    );
  }

  // Method to convert ProjectWithSpeeches to JSON for Firestore
  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'eventID': eventID,
      'title': title,
      'hostDate': hostDate,
      'status': status,
      'location': location,
    };
  }

}
