import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:new_app/service/google_auth.dart';

class AuthenticationController extends GetxController {
  AuthenticationController();

  // create an instance of service
  final FirebaseService _firebaseService = FirebaseService();
  final box = GetStorage();
  // Create an observable boolean
  var isLoading = false.obs;

  // 1. Create an observable user object
  var user = Rxn<User>();

  // @override
  // void onReady(){
  //   super.onReady();

  //   // Delay slightly to ensure Splash screen is visible
  //   Future.delayed(const Duration(seconds: 2),(){
  //     if(user.value != null){
  //       Get.offAllNamed(RouteName.dashboard);
  //     }else{
  //       Get.offAllNamed(RouteName.login);
  //     }
  //   });
  // }

  @override
  void onInit() {
    super.onInit();
    // 2. Automatically bind the current Firebase user to our observable
    user.bindStream(FirebaseAuth.instance.authStateChanges());

    // check local storage immediately
    bool wasLoggedIn = box.read('isLoggedIn') ?? false;

    // smart redirect
    Future.delayed(const Duration(seconds: 2), () {
      if (wasLoggedIn && FirebaseAuth.instance.currentUser != null) {
        // high confidence: use is logged in
        Get.offAllNamed(RouteName.dashboard);
      } else {
        // user needs to login or session expired;
        Get.offAllNamed(RouteName.login);
      }
    });
  }

  void loginWithGoogle() async {
    if (isLoading.value) return; // Prevent double-taps

    try {
      isLoading.value = true; // start loading
      // show a loading dialog using GetX

      final userCredential = await _firebaseService.signInWithGoogle();

      Get.back(); //close the loading dialog

      if (userCredential != null) {
        // Save to local storage for instant reload

        box.write('isLoggedIn', true);
        box.write('userName', userCredential.user?.displayName);
        Get.offAllNamed(RouteName.dashboard);
      }
    } catch (e) {
      Get.back();
      Get.snackbar(
        "Login Failed",
        "Something went wrong while signing in with Google.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primaryButton,
        colorText: AppColors.white,
      );
    } finally {
      // use finally to ensure loading stops even if it fails
      isLoading.value = false;
    }
  }

  // Clear storage on logout
  void logout() async {
    await FirebaseAuth.instance.signOut();
    box.erase(); // Wipe local storage
    Get.offAllNamed(RouteName.login);
  }

  void navigateToLogin() {
    Get.toNamed(RouteName.login);
  }
}
