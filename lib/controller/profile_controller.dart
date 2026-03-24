import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:new_app/service/google_auth.dart';

class ProfileController extends GetxController {
  final FirebaseService _authService = FirebaseService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  ProfileController();

  PageController? pageController;

  // Observable user
  var user = Rxn<User>();

  // observable for firebase user data 
  var userData =<String, dynamic>{}.obs;
  var isLoading = false.obs;

  @override
  void onInit(){
    super.onInit();

    // keep the user data in sync with Firebase
    user.bindStream(FirebaseAuth.instance.authStateChanges());

    // fetch the corresponding firestore document 
    ever(user, (User? u){
      if(u != null){
        fetchFirestoreData(u.uid);
      }else {
        userData.clear();
      }
    });
  }


  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;
  

  // Fetch data from 'users' collection
  void fetchFirestoreData(String uid) async {
    try {
      isLoading(true);
      DocumentSnapshot doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        userData.value = doc.data() as Map<String, dynamic>;
      }
    } catch (e) {
      print("Error fetching profile: $e");
    } finally {
      isLoading(false);
    }
  }

  void logout() async{
    await _authService.signOut();
    // No need to manually navigate if your main.dart handles auth changes;
    // otherwise: Get.offAllNamed(RouteName.login);
  }


  void navigateToLogin() {
    Get.toNamed(RouteName.login);
  }
}
