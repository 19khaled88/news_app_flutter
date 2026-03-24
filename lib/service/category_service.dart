import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:new_app/modal/category_model.dart';

class CategoryService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Add category to firestore
  Future<void> addCategory(CategoryModel category) async {
    try {
      await _db.collection('news_categories').add(category.toJson());
    } catch (e) {
      throw Exception("Error adding category: $e");
    }
  }

  // fetch categories ( real-time stream )
  Stream<List<CategoryModel>> getCategories() {
    return _db
        .collection('news_categories')
        .orderBy('name')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => CategoryModel.fromSnapshot(doc))
              .toList(),
        );
  }
}
