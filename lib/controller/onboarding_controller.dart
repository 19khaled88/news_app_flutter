import 'package:get/get.dart';
import 'package:new_app/res/routes/route_name.dart';

import '../res/constants/constants.dart';

class OnboardingController extends GetxController {
OnboardingController();

  final _currentIndex = 0.obs;
  int get currentIndex => _currentIndex.value;
  set currentIndex(int value) => _currentIndex.value = value;

  final PageController pageController = PageController();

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
    Get.offNamed(RouteName.authentication);
  }
}