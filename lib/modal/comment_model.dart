import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  final String id;
  final String postId;
  final String userId;
  final String userName;
  final String userImageUrl;
  final String comment;
  final String? parentId;
  final bool hasChildren;
  final DateTime createdAt;

  CommentModel({
    required this.id,
    required this.postId,
    required this.userId,
    required this.userName,
    required this.userImageUrl,
    required this.comment,
    this.parentId,
    required this.hasChildren,
    required this.createdAt,
  });

  factory CommentModel.fromMap(String id, Map<String, dynamic> data) {
    return CommentModel(
      id: id,
      postId: data['postId'],
      userId: data['userId'],
      userName:data['userName'] ?? 'Anonymous',
      userImageUrl:data['userImageUrl'] ?? '',
      comment: data['comment'],
      hasChildren: data['hasChildren'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  // factory CommentModel.fromMap(DocumentSnapshot doc){
  //   final data = doc.data() as Map<String, dynamic>;
  //   return CommentModel(
  //     id: doc.id,
  //      postId: data['postId'],
  //     userId: data['userId'],
  //     userName:data['userName'] ?? 'Anonymous',
  //     userImageUrl:data['userImageUrl'] ?? '',
  //     comment: data['comment'],
  //     hasChildren: data['hasChildren'] ?? false,
  //     createdAt: (data['createdAt'] as Timestamp).toDate(),
  //   );
  // }

  Map<String, dynamic> toMap() {
    return {
      'id':id,
      'postId': postId,
      'userId': userId,
      'userName':userName,
      'userImageUrl':userImageUrl,
      'comment': comment,
      'parentId': parentId,
      'hasChildren': hasChildren,
      'createdAt': createdAt,
    };
  }
}
