import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:new_app/res/routes/route_name.dart';

class LoginController extends GetxController {
  // 1. create text controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  var isLoading = false.obs;



  LoginController();

  

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;

  
  // 2. Function to push data to firestore
  Future<void> loginUser() async {
    if (isLoading.value) return;
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill all fields",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(15),
      );
      return;
    }

    try {
      isLoading(true);

      // Firebase auth sign in
      await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      

      Get.snackbar(
        "Success",
        "Welcome back!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // 4. Navigate to Home/Dashboard
      Get.offAllNamed(RouteName.dashboard);
    } on FirebaseAuthException catch (e) {
     
      String errorMessage = '';

      if (e.code == 'user-not-found') {
        errorMessage = 'No user found for that email';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Wrong password provided';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'The email address is badly formatted';
      } else {
        errorMessage = e.message ?? 'Authentication failed';
      }

      Get.snackbar(
        "Login Failed",
        errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(15),
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      
        isLoading(false);
      
    }
  }

  void navigateToSignUp() {
    Get.toNamed(RouteName.signup);
  }

  void navigateToAuthentication() {
    Get.toNamed(RouteName.authentication);
  }

  void navigateToHomePage() {
    // Get.toNamed(RouteName.dashboard);
    Get.offAllNamed(RouteName.dashboard);
  }

  // @override
  // void onClose() {
  //   emailController.dispose();
  //   passwordController.dispose();
  //   super.onClose();
  // }
}
