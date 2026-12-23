import 'package:cloud_firestore/cloud_firestore.dart';

class Post {
  final String id;
  final String subjectId;
  final String title;
  final String description;
  final String driveLink;
  final DateTime? createdAt;

  const Post({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.description,
    this.driveLink = '',
    required this.createdAt,
  });

  factory Post.fromDocument(
      DocumentSnapshot<Map<String, dynamic>> doc,
      ) {
    final data = doc.data() ?? {};

    return Post(
      id: doc.id,
      subjectId: data['subjectId'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      driveLink: data['driveLink'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}