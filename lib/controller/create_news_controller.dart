import 'package:get/get.dart';
import 'package:new_app/res/constants/constants.dart';

class CreateNewsController extends GetxController {
final titleController = TextEditingController();
final contentController = TextEditingController();

// state variables
var selectCategory = 'Sports'.obs;
var isVideoPost = false.obs;
var mediaPath = ''.obs;
var isLoading = false.obs;

final List<String> categories =['Sports', 'Politics', 'Tech', 'Health', 'Business'];


CreateNewsController();

  final _obj = ''.obs;
  set obj(value) => this._obj.value = value;
  get obj => this._obj.value;
}