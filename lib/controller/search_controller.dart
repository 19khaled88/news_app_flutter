import 'package:get/get.dart';
import 'package:new_app/res/constants/constants.dart';

class NewsSearchController extends GetxController {

NewsSearchController();

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;

  var searchController = TextEditingController();

   void onCancelPressed() {
    searchController.clear();
  }
}
