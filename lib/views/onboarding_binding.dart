import 'package:get/get.dart';
import 'package:new_app/controller/onboarding_controller.dart';

class OnboardingBinding extends Bindings{

  @override
  void dependencies(){
    Get.put(OnboardingController());
  }
  
}