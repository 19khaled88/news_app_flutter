import 'package:get/get.dart';

class PrivacyPolicyController extends GetxController {
  final lastUpdated = 'March 2026'.obs;

  PrivacyPolicyController();

  final _obj = ''.obs;
  set obj(value) => this._obj.value = value;
  get obj => this._obj.value;

  // method if you wanted to track if the user scrolled to the bottom 
  void onPolicyAccepted(){
    Get.back();
  }
}
