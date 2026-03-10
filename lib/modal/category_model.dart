import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryModel {
  String? id;
  String name;
  String? imageUrl;
  DateTime? createdAt;

  CategoryModel({this.id, required this.name, this.imageUrl, this.createdAt});

  // convert model to json for firestore
  Map<String, dynamic> toJson() => {
    'name': name,
    "imageUrl": imageUrl ?? "",
    'createdAt': createdAt ?? FieldValue.serverTimestamp(),
  };

  // Create Model from Firestore Document
  factory CategoryModel.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    final data = snapshot.data()!;
    return CategoryModel(
      id: snapshot.id,
      name: data['name'],
      imageUrl: data['imageUrl'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
}
