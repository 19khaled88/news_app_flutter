import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:new_app/modal/news_model.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route_name.dart';

class HomeController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxList<String> categoryList = <String>[].obs;
  final RxList<NewsModel> swiperNews = <NewsModel>[].obs;
  final RxList<NewsModel> newsList = <NewsModel>[].obs;

  HomeController();

  final _currentSelectedCategoryIndex = 0.obs;
  int get currentSelectedCategoryIndex => _currentSelectedCategoryIndex.value;
  set currentSelectedCategoryIndex(int value) =>
      _currentSelectedCategoryIndex.value = value;

  void changeCurrentCategoryIndex(int value) {
    _currentSelectedCategoryIndex.value = value;

    fetchNewsByCategory(categoryList[value]);
  }

  @override
  void onInit() {
    super.onInit();

    fetchCategories();
    fetchAllNews();
  }

  Future<void> fetchCategories() async {
    try {
      var snapshot = await _firestore.collection("categories").get();

      categoryList.clear();

      for (var doc in snapshot.docs) {
        categoryList.add(doc['name']);
      }

      if (categoryList.isNotEmpty) {
        fetchNewsByCategory(categoryList[0]);
      }
    } catch (e) {
      print('Error fetching categories: $e');
    }
  }

  Future<void> fetchNewsByCategory(String category) async {
    print("Fetching news for category: $category");
    var snapshot = await _firestore
        .collection('news_post')
        .where('category', isEqualTo: category)
        .get();

    swiperNews.clear();

    for (var doc in snapshot.docs) {
      swiperNews.add(NewsModel.fromFirestore(doc.data(), doc.id));
    }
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

  // For Swiper
  final _currentSwiperIndex = 0.obs;
  int get currentSwiperIndex => _currentSwiperIndex.value;
  set currentSwiperIndex(value) => _currentSwiperIndex.value = value;

  void changeSwiperIndex(int value) => _currentSwiperIndex.value = value;

  // Sample content for each category
  final categoryContent = <List<Color>>[
    [Colors.red, Colors.red.shade200, Colors.red.shade400], // Explore
    [Colors.blue, Colors.blue.shade200, Colors.blue.shade400], // Entertainment
    [Colors.green, Colors.green.shade200, Colors.green.shade400], // Sports
    [Colors.orange, Colors.orange.shade200, Colors.orange.shade400], // Politics
    [Colors.purple, Colors.purple.shade200, Colors.purple.shade400], // Travel
  ];

  void navigateToNewsDetails(String id) {
    Get.toNamed(
      RouteName.newsDetails, 
      arguments: id
    );
  }

  void goToSearchView() {
    Get.toNamed(RouteName.search);
  }

  void goToViewAll() {
    Get.toNamed(RouteName.viewAll);
  }
}
