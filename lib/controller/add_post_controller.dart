
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'package:new_app/res/constants/constants.dart';

class AddPostController extends GetxController {
  final titleController = TextEditingController();
  final detailsController = TextEditingController();
  final videoLinkController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  final String cloudName = 'be-fresh-ltd';
  final String uploadPreset = 'news_app';

  // var selectedType = 'Politics'.obs; // default value
  var selectedDate = DateTime.now().obs;
  var isLoading = false.obs;

  // store bytes for web/mobile compatibility
  var webImage = Uint8List(0).obs;
  var selectedImagePath = ''.obs;

  final formKey = GlobalKey<FormState>(); // Optional but good practice
  var refreshTrigger = 0.obs; // A dummy variable to satisfy Obx
  bool get isFormValid =>
      titleController.text.isNotEmpty &&
      detailsController.text.isNotEmpty &&
      selectedImagePath.value.isNotEmpty;

  void pickDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) selectedDate.value = picked;
  }

  Future<String?> uploadToCloudinary() async {
    if (selectedImagePath.value.isEmpty) return null;

    try {
      var request = http.MultipartRequest(
        'POST',
        // Replace YOUR_CLOUD_NAME with your actual Cloudinary Cloud Name
        Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload'),
      );

      // 1. Set your Unsigned Preset Name
      request.fields['upload_preset'] = uploadPreset;

      // 2. SET THE FOLDER NAME HERE
      // This will group all news images into one folder in your Media Library
      request.fields['folder'] = 'news_app_posts';

      request.files.add(
        await http.MultipartFile.fromPath('file', selectedImagePath.value),
      );

      var response = await request.send();
      var responseData = await response.stream.toBytes();
      var responseString = String.fromCharCodes(responseData);
      var jsonRes = jsonDecode(responseString);

      return jsonRes['secure_url'];
    } catch (e) {
      print("Cloudinary Error: $e");
      return null;
    }
  }

  Future<void> uploadPost() async {
    //  1. validation
    if (titleController.text.isEmpty ||
        detailsController.text.isEmpty ||
        selectedImagePath.value.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill title, content, and select an image",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading(true);

      // 2. Upload Image to Cloudinary
      String? imageUrl = await uploadToCloudinary();

      if (imageUrl == null) {
        Get.snackbar("Error", "Image upload failed");
        return;
      }
      // 2.1 Generate doc reference first
      // this creates a reference with a unique ID without saving yet
      DocumentReference docRef = _firestore.collection('news_post').doc();

      // 3. Prepare post data
      Map<String, dynamic> postData = {
        'id': docRef.id,
        'title': titleController.text.trim(),
        'category': selectedType.value,
        'date': selectedDate.value.toIso8601String(),
        'videoLink': videoLinkController.text.trim(),
        'details': detailsController.text.trim(),
        'image': imageUrl,
        'views': 0, // Professional counter initialization
        'likesCount': 0, // Professional counter initialization
        'likedBy': [], // Track user IDs who liked
        'bookmarkedBy': [],
        'createdAt': FieldValue.serverTimestamp(), // Sort by newest
      };

      // 4. save to firestore
      // await _firestore.collection('news_post').add(postData);
      await docRef.set(postData);

      Get.snackbar("Success", "News posted successfully");

      // 5. reset form
      titleController.clear();
      detailsController.clear();
      videoLinkController.clear();

      selectedImagePath.value = '';
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  AddPostController();

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Reactive list for the dropdown
  var categoryList = <String>[].obs;
  var selectedType = ''.obs;
  var isCategoryLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();

    // these listeners force the obx in the UI to re-evaluate when text changes
    // Every time the user types, we increment the trigger
    titleController.addListener(() => refreshTrigger.value++);
    detailsController.addListener(() => refreshTrigger.value++);
  }

  Future<void> fetchCategories() async {
    try {
      isCategoryLoading(true);
      QuerySnapshot snapshot = await _firestore.collection('categories').get();

      // Extract the 'name' field from each document
      categoryList.value = snapshot.docs
          .map((doc) => doc['name'] as String)
          .toList();

      // set the first item as default if list is no empty
      if (categoryList.isNotEmpty) {
        selectedType.value = categoryList.first;
      }
    } catch (e) {
      Get.snackbar("Error", 'Could not load categories: $e');
    } finally {
      isCategoryLoading(false);
    }
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      if (kIsWeb) {
        // for Web: Read as Bytes
        var f = await image.readAsBytes();
        webImage.value = f;
        selectedImagePath.value = image.path; // Just to trigger the UI logic
      } else {
        selectedImagePath.value = image.path;
      }
    }
  }
}
