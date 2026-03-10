import 'package:get/get.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:url_launcher/url_launcher.dart';

class RateAppController extends GetxController {
  var rating = 0.obs;
  var comment = "".obs;

  final String playStoreUrl =
      "https://play.google.com/store/apps/details?id=your.package.name";

  RateAppController();

  void setRating(int value) {
    rating.value = value;
  }

  final _obj = ''.obs;
  set obj(value) => this._obj.value = value;
  get obj => this._obj.value;

  Future<void> submitRating() async {
    if (rating.value == 0) {
      Get.snackbar("Select required", "Please select a start rating");
      return;
    }
    if (rating.value >= 4) {
      // High rating: redirect to store
      final Uri url = Uri.parse(playStoreUrl);
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } else {
      // low rating: thank them and perhaps redirect to contact us
      Get.defaultDialog(
        title: "Thank you!",
        middleText:
            "We're sorry you had a sub-par experience. Would you like to tell us how we can improve?",
        textConfirm: "Give Feedback",
        onConfirm: () {
          Get.back(); // close dialog
          // Get.toNamed(RouteName.contactUs); // navigate to feedback
        },
      );
    }
  }
}
