import 'package:get/get.dart';
import 'package:new_app/res/constants/constants.dart';

class ContactUsController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  var isLoading = false.obs;

  void submitForm() async {
    if (formKey.currentState!.validate()) {
      isLoading.value = true;

      await Future.delayed(const Duration(seconds: 2));

      isLoading.value = false;
      Get.snackbar(
        "Success",
        "Your message has been sent successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // clear fields 
      nameController.clear();
      emailController.clear();
      messageController.clear();
    }
  }



  ContactUsController();

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;

  void sendEmail() {
    print("Opening Email...");
  }

  void makePhoneCall(){
    print('Opening Dialer....');
  }

  @override
  void onClose(){
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }
}
