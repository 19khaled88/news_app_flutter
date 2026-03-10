import 'package:get/get.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route_name.dart';

class HomeController extends GetxController {
  HomeController();

  final _currentSelectedCategoryIndex = 0.obs;
  int get currentSelectedCategoryIndex => _currentSelectedCategoryIndex.value;
  set currentSelectedCategoryIndex(int value) =>
      _currentSelectedCategoryIndex.value = value;

  void changeCurrentCategoryIndex(int value) =>
      _currentSelectedCategoryIndex.value = value;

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

  void navigateToNewsDetails() {
    Get.toNamed(RouteName.newsDetails);
  }

  void goToSearchView() {
    Get.toNamed(RouteName.search);
  }

  void goToViewAll() {
    Get.toNamed(RouteName.viewAll);
  }
}
