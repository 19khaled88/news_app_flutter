import 'package:get/get.dart';
import 'package:new_app/res/routes/route_name.dart';

class LoginController extends GetxController {
LoginController();

  final _obj = ''.obs;
  set obj(value) => this._obj.value = value;
  get obj => this._obj.value;


   void navigateToSignUp(){
    Get.toNamed(RouteName.signup);
  }

  void navigateToAuthentication(){
    Get.toNamed(RouteName.authentication);
  }

  void navigateToHomePage(){
    Get.toNamed(RouteName.home);
  }
}