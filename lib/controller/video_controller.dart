import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:new_app/modal/news_model.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route_name.dart';

class VideoController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final RxList<NewsModel> newsList = <NewsModel>[].obs;

  // Track loading state manually for the first fetch
  final RxBool isLoading = true.obs;
  
  // This stream will keep the UI updated automatically
  Stream<QuerySnapshot> get videoStream =>
      _db.collection('news_post').snapshots();
  VideoController();

  void onVideoArticleTapped(DocumentSnapshot doc) {
    Get.toNamed(RouteName.newsDetails, arguments: doc.data());
  }

  void navigateToNewsDetails(String id) {
    if(id.isEmpty) return;
    Get.toNamed(RouteName.newsDetails, arguments: id);
  }

  PageController? pageController;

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
      isLoading.value = true;
      var snapshot = await _db.collection('news_post').get();
      
      newsList.clear();

      for (var doc in snapshot.docs) {
        newsList.add(NewsModel.fromFirestore(doc.data(), doc.id));
      }
    } catch (e) {
      print("Error fetching news: $e");
    } finally {
      isLoading.value = false;
    }
  }

  
}
