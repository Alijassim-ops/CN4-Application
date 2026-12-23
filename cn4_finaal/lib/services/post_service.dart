import 'package:cloud_firestore/cloud_firestore.dart';
import '../main.dart';
import '../models/post.dart';

class PostService {
  Stream<List<Post>> postsFor(String subjectId) {
    if (!firebaseReady) {
      return Stream<List<Post>>.error(
        Exception('Connect Firebase to load saved posts.'),
      );
    }

    return FirebaseFirestore.instance
        .collection('posts')
        .where('subjectId', isEqualTo: subjectId)
        .snapshots()
        .map((snapshot) {
      final posts = snapshot.docs.map(Post.fromDocument).toList();

      posts.sort(
            (a, b) => (b.createdAt ?? DateTime(2000))
            .compareTo(a.createdAt ?? DateTime(2000)),
      );

      return posts;
    });
  }

  Future<void> addPost({
    required String subjectId,
    required String title,
    required String description,
    required String driveLink,
  }) async {
    if (!firebaseReady) {
      throw Exception('Firebase is not connected yet.');
    }

    await FirebaseFirestore.instance.collection('posts').add({
      'subjectId': subjectId,
      'title': title.trim(),
      'description': description.trim(),
      'driveLink': driveLink.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updatePost({
    required String postId,
    required String title,
    required String description,
    required String driveLink,
  }) async {
    if (!firebaseReady) {
      throw Exception('Firebase is not connected yet.');
    }

    await FirebaseFirestore.instance
        .collection('posts')
        .doc(postId)
        .update({
      'title': title.trim(),
      'description': description.trim(),
      'driveLink': driveLink.trim(),
    });
  }

  Future<void> deletePost(Post post) async {
    if (!firebaseReady) {
      throw Exception('Firebase is not connected yet.');
    }

    await FirebaseFirestore.instance
        .collection('posts')
        .doc(post.id)
        .delete();
  }
}