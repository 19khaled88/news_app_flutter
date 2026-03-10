import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route_name.dart';

class VideoController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // This stream will keep the UI updated automatically
  Stream<QuerySnapshot> get videoStream =>
      _db.collection('news_post').snapshots();
  VideoController();

  void onVideoArticleTapped(DocumentSnapshot doc) {
    Get.toNamed(RouteName.newsDetails, arguments: doc.data());
  }

  PageController? pageController;

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;
}
