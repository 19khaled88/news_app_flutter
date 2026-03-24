import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:new_app/modal/news_model.dart';
import 'package:new_app/res/routes/route_name.dart';

class ViewAllController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxList<NewsModel> newsList = <NewsModel>[].obs;

  ViewAllController();

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;

  @override
  void onInit() {
    super.onInit();

    fetchAllNews();
  }

  Future<void> fetchAllNews() async {
    try {
      var snapshot = await _firestore.collection('news_post').get();

      newsList.clear();

      for (var doc in snapshot.docs) {
        newsList.add(NewsModel.fromFirestore(doc.data(), doc.id));
      }
    } catch (e) {
      print("Error fetching news: $e");
    }
  }

  void navigateToNewsDetails(String id) {
    Get.toNamed(RouteName.newsDetails, arguments: id);
  }
}
