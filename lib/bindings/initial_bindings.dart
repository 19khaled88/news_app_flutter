import 'package:get/get.dart';
import 'package:new_app/controller/authentication_controller.dart';

class InitialBindings extends Bindings{
  @override
  void dependencies(){
    // 'permanent:true' keeps the login state alive even if you switch screens 
    Get.put(AuthenticationController(), permanent: true);
  }
}