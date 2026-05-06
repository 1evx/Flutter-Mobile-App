import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:folks_management/constants/collections.dart';
import 'package:folks_management/models/post.dart';
import 'package:folks_management/models/user.dart';

class PostRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  
  Future<List<Post>> fetchAllPostsByActivityID(String activityID) async {

    try {

        QuerySnapshot snapshot = await _firestore
            .collectionGroup(postSubCollection)
            .where('activityID', isEqualTo: activityID)
            .get();

      // Process each post document
      List<Post> posts = await Future.wait(snapshot.docs.map((doc) async {
        // Fetch the parent user document to get the user information
        DocumentSnapshot userDoc = await doc.reference.parent.parent!.get();
        Post post = Post.fromFirestore(doc);
        post.user = User.fromFirestore(
            userDoc); 

        return post;
      }).toList());

      return posts;
    } catch (e) {
      print('Error fetching posts: $e');
      throw e;
    }
  }
}
