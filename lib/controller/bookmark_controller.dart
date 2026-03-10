import 'package:get/get.dart';
import 'package:new_app/res/routes/route_name.dart';

class BookmarkController extends GetxController {
  BookmarkController();

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;

  void navigateToNewsDetails() {
    Get.toNamed(RouteName.newsDetails);
  }
}
