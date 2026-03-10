import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:new_app/res/routes/route_name.dart';

import '../res/constants/constants.dart';

class OnboardingController extends GetxController {
OnboardingController();

  final PageController pageController = PageController();
  final _currentIndex = 0.obs;

  final box = GetStorage();

  int get currentIndex => _currentIndex.value;
  set currentIndex(int value) => _currentIndex.value = value;


  void changeIndex(int value){
    currentIndex = value;
  }

  void changePage(int value){
    pageController.animateToPage(
      value, 
      duration: Duration(milliseconds: 500), 
      curve: Curves.easeInOut,
    );
  }

  

  void onContinueOrSkipPressed(){
    // Save that onboarding has been completed
    box.write('onboardingDone', true);

    // navigate to login or home;
    Get.offNamed(RouteName.authentication);
  }
}