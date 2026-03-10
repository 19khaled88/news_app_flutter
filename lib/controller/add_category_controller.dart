import 'dart:io';
import 'package:get/get.dart';
import 'package:new_app/service/cloudinary_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/service/category_service.dart';

class AddCategoryController extends GetxController {
  final CloudinaryService _cloudinary = CloudinaryService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final CategoryService _service = CategoryService();

  final categoryNameController = TextEditingController();
  var selectedImagePath = ''.obs; // from imagePicker
  var isLoading = false.obs;

  // final String cloudName = 'be-fresh-ltd';
  // final String uploadPreset = 'news_app';

  AddCategoryController();

  final _obj = ''.obs;
  set obj(value) => this._obj.value = value;
  get obj => this._obj.value;

  Future<void> saveCategoryWithImage() async {
    final String name = categoryNameController.text.trim();
    final String path = selectedImagePath.value;

    // 1. Pre-flight validation
    if (name.isEmpty || path.isEmpty) {
      _showSnackbar(
        'Input Required',
        "Please provide both a name and an image.",
        isError: true,
      );

      return;
    }

    isLoading.value = true;
    try {
      // step 2: upload to cloudinary
      File file = File(path);
      String? imageUrl = await _cloudinary.uploadImage(file);

      if (imageUrl == null) {
        throw Exception("Cloudinary returned a null URL.");
      }

      // 3. Database Transaction
      await _firestore.collection('categories').add({
        'name': categoryNameController.text.trim(),
        'imageUrl': imageUrl,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // step 4: Success Navigation & Feedback
      Get.back();
      _showSnackbar('Success', "Category '$name' created successfully.");

      // Clear inputs if necessary
      categoryNameController.clear();
      selectedImagePath.value = '';
    } catch (e) {
      _showSnackbar("upload Error", e.toString(), isError: true);
    } finally {
      isLoading.value = false;
    }
  }

  // Helper method to keep UI code DRY
  void _showSnackbar(String title, String message, {bool isError = false}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isError ? Colors.redAccent : Colors.green,
      colorText: Colors.white,
      margin: const EdgeInsets.all(15),
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void onClose() {
    categoryNameController.dispose();
    super.onClose();
  }
}
