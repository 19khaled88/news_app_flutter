import 'package:get/get.dart';

class AddVideoController extends GetxController {


AddVideoController();

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;
}