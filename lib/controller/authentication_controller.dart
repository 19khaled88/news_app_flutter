import 'package:get/get.dart';
import 'package:new_app/res/routes/route_name.dart';

class AuthenticationController extends GetxController {


AuthenticationController();

  void navigateToLogin(){
    Get.toNamed(RouteName.login);
  }
}