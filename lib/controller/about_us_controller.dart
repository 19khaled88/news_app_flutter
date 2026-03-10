import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutUsController extends GetxController {
  // Hardcoded or fetched from package_info_plus
  final appVersion = "1.0.2".obs;
  final buildNumber = "10".obs;

  void launchWebsite() async {
    const url = 'https://yourwebsite.com';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  void launchSocial(String platform) {
    // Logic for Twitter, LinkedIn, etc.
    print("Opening $platform...");
  }

  AboutUsController();

  final _obj = ''.obs;
  set obj(value) => this._obj.value = value;
  get obj => this._obj.value;
}
