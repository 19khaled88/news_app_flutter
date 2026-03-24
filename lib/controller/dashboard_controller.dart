import 'package:get/get.dart';
import 'package:new_app/res/constants/constants.dart';

class DashboardController extends GetxController {
  DashboardController();

  final _currentNavIndex = 0.obs;
  late PageController pageController;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  //  HomeController? homeController = Get.put(HomeController());
  //  VideoController? videoController = Get.put(VideoController());
  //  CategoryController? categoryController = Get.put(CategoryController());
  //  ProfileController? profileController = Get.put(ProfileController());

  //  PageController? pageController = PageController();

  int get currentNavIndex => _currentNavIndex.value;
  set currentNavIndex(int value) => _currentNavIndex.value = value;
}
