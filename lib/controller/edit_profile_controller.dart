import 'dart:io';
import 'package:http/http.dart' as http; // add http package
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/service/google_auth.dart';

class EditProfileController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ImagePicker _picker = ImagePicker();

  EditProfileController();

  // create an instance of service
  final FirebaseService _firebaseService = FirebaseService();

  var isUpdating = false.obs;
  var profilePicUrl = ''.obs; // Observable for the network image

  // observable for the selected local image file
  var selectedImagePath = ''.obs;

  // cloudinary config
  final String cloudName = 'be-fresh-ltd';
  final String uploadPreset = 'news_app';

  // 1. Create an observable user object
  var user = Rxn<User>();

  Future<void> updateUserProfile() async {
    if (isClosed) return;
    isUpdating.value = true;

    try {
      String uid = _auth.currentUser!.uid;
      String? imageUrl;

      if (selectedImagePath.value.isNotEmpty) {
        imageUrl = await _uploadCloudinary(File(selectedImagePath.value));
      }

      // create a map of data to update
      Map<String, dynamic> updateData = {
        'name': nameController.text.trim(),
        'phone': phoneController.text.trim(),
        'updated_at': FieldValue.serverTimestamp(),
      };

      // add image url to map if we got one
      if (imageUrl != null) {
        updateData['photoUrl'] = imageUrl;

        // also update firebase auth profile for consistency
        await _auth.currentUser?.updatePhotoURL(imageUrl);
      }

      // insert/update data in firestore
      await _firestore.collection('users').doc(uid).update(updateData);

      // 1. Logic to update Firebase Profile
      await _auth.currentUser?.updateDisplayName(nameController.text);

      // 2. Local Update
      user.refresh();
      Get.back(); // Return to Profile Page

      Get.snackbar(
        "Success",
        "Profile updated successfully",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isUpdating.value = false;
    }
  }

  final _obj = ''.obs;
  set obj(value) => this._obj.value = value;
  get obj => this._obj.value;

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
  }

  void fetchUserData() async {
    User? currentUser = _auth.currentUser;
    if (currentUser == null) return;

    try {
      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .get();

      if (userDoc.exists) {
        Map<String, dynamic> data = userDoc.data() as Map<String, dynamic>;

        nameController.text = data['name'] ?? '';
        emailController.text = data['email'] ?? '';
        profilePicUrl.value = data['photoUrl'] ?? '';
        // populate phone if it exists in firestore
        phoneController.text = data['phone'] ?? '';
      }
    } catch (e) {
      print("Error fetching firestore data: $e");
    }
  }

  // Pick image from gallery
  Future<void> pickProfileImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if (image != null) {
      selectedImagePath.value = image.path;
    }
  }

  // upload image to cloudinary
  Future<String?> _uploadCloudinary(File imageFile) async {
    try {
      final url = Uri.parse(
        'https://api.cloudinary.com/v1_1/$cloudName/image/upload',
      );

      final request = http.MultipartRequest('POST', url)
        ..fields['upload_preset'] = uploadPreset
        ..fields['folder'] = 'news_user_profile_pic'
        ..files.add(await http.MultipartFile.fromPath('file', imageFile.path));

      final response = await request.send();
      if (response.statusCode == 200) {
        final responseData = await response.stream.toBytes();
        final responseString = String.fromCharCodes(responseData);
        final jsonMap = jsonDecode(responseString);
        return jsonMap['secure_url']; // This is the public HTTPS URL
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
