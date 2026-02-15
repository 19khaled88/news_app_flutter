import 'package:get/get.dart';
import 'package:new_app/res/routes/route_name.dart';

class SignUpController extends GetxController {


SignUpController();

  final _obj = ''.obs;
  set obj(value) => this._obj.value = value;
  get obj => this._obj.value;


  void navigateToSignIn(){
    Get.toNamed(RouteName.login);
  }

  void navigateToAuthentication(){
    Get.toNamed(RouteName.authentication);
  }
}