import 'package:get/get.dart';

class CommentController extends GetxController {
var showComments = false.obs;

void openComments() =>showComments.value = true;
void closeComments() => showComments.value = false;

CommentController();

    final _obj = ''.obs;
    set obj(value) => _obj.value = value;
    String get obj => _obj.value;
}