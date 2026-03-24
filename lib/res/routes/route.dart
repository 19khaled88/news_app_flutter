import 'package:new_app/controller/about_us_controller.dart';
import 'package:new_app/controller/add_category_controller.dart';
import 'package:new_app/controller/add_post_controller.dart';
import 'package:new_app/controller/add_video_controller.dart';
import 'package:new_app/controller/authentication_controller.dart';
import 'package:new_app/controller/bookmark_controller.dart';
import 'package:new_app/controller/category_controller.dart';
import 'package:new_app/controller/contact_us_controller.dart';
import 'package:new_app/controller/dashboard_controller.dart';
import 'package:new_app/controller/edit_profile_controller.dart';
import 'package:new_app/controller/home_controller.dart';
import 'package:new_app/controller/login_controller.dart';
import 'package:new_app/controller/news_details_controller.dart';
import 'package:new_app/controller/onboarding_controller.dart';
import 'package:new_app/controller/privacy_policy_controller.dart';
import 'package:new_app/controller/profile_controller.dart';
import 'package:new_app/controller/rate_app_controller.dart';
import 'package:new_app/controller/search_controller.dart';
import 'package:new_app/controller/sign_up_controller.dart';

import 'package:new_app/controller/video_controller.dart';
import 'package:new_app/controller/view_all_controller.dart';
import 'package:new_app/middleware/auth_middleware.dart';

import 'package:new_app/res/routes/route_name.dart';
import 'package:get/get.dart';
import 'package:new_app/views/about_us_page.dart';
import 'package:new_app/views/add_category_page.dart';
import 'package:new_app/views/add_post_page.dart';
import 'package:new_app/views/add_video_page.dart';
import 'package:new_app/views/authentication_page.dart';
import 'package:new_app/views/bookmark_page.dart';
import 'package:new_app/views/category_page.dart';
import 'package:new_app/views/contact_us.dart';
import 'package:new_app/views/dashboard_page.dart';
import 'package:new_app/views/edit_profile_page.dart';
import 'package:new_app/views/home_page.dart';
import 'package:new_app/views/login_page.dart';
import 'package:new_app/views/news_details_page.dart';
import 'package:new_app/views/onboarding_binding.dart';
import 'package:new_app/views/onboarding_page.dart';
import 'package:new_app/views/privacy_policy_page.dart';
import 'package:new_app/views/profile_page.dart';
import 'package:new_app/views/rate_app_page.dart';
import 'package:new_app/views/search_page.dart';
import 'package:new_app/views/sign_up_page.dart';
import 'package:new_app/views/splash_page.dart';
import 'package:new_app/views/video_page.dart';
import 'package:new_app/views/view_all_page.dart';

class AppRoutes {
  static List<GetPage<dynamic>> getRoutes() => [
    GetPage(
      name: RouteName.splash,
      page: () => const SplashPage(),
      binding: OnboardingBinding(),
      // binding: BindingsBuilder((){
      //   Get.lazyPut<SplashController>(()=>SplashController());
      // }),
    ),

    GetPage(
      name: RouteName.onboarding,
      page: () => const OnboardingPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<OnboardingController>(() => OnboardingController());
      }),
    ),

    GetPage(
      name: RouteName.authentication,
      page: () => const AuthenticationPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AuthenticationController>(() => AuthenticationController());
      }),
    ),

    GetPage(
      name: RouteName.login,
      page: () => const LoginPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LoginController>(() => LoginController());
      }),
    ),

    GetPage(
      name: RouteName.signup,
      page: () => const SignUpPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SignUpController>(() => SignUpController());
      }),
    ),

    GetPage(
      name: RouteName.home,
      page: () => const HomePage(),
      // middlewares: [AuthMiddleware()],
      binding: BindingsBuilder(() {
        Get.lazyPut<HomeController>(() => HomeController());
      }),
    ),

    GetPage(
      name: RouteName.newsDetails,
      page: () => const NewDetailsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NewsDetailsController>(() => NewsDetailsController());
      }),
    ),

    GetPage(
      name: RouteName.dashboard,
      page: () => const DashboardPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DashboardController>(() => DashboardController());
        // Get.lazyPut<HomeController>(() => HomeController());
        // Get.lazyPut(() => CategoryController());
        // Get.lazyPut(() => VideoController());
        // Get.lazyPut(() => ProfileController()); // ✅ ADD THIS
      }),
    ),

    GetPage(
      name: RouteName.profile,
      page: () => const ProfilePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ProfileController>(() => ProfileController());
      }),
    ),

    GetPage(
      name: RouteName.video,
      page: () => const VideoPage(),
      middlewares: [AuthMiddleware()],
      binding: BindingsBuilder(() {
        Get.lazyPut<VideoController>(() => VideoController());
      }),
    ),

    GetPage(
      name: RouteName.category,
      page: () => const CategoryPage(),
      middlewares: [AuthMiddleware()],
      binding: BindingsBuilder(() {
        Get.lazyPut<CategoryController>(() => CategoryController());
      }),
    ),

    GetPage(
      name: RouteName.search,
      page: () => const SearchPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NewsSearchController>(() => NewsSearchController());
      }),
    ),

    GetPage(
      name: RouteName.viewAll,
      page: () => const ViewAllPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ViewAllController>(() => ViewAllController());
      }),
    ),

    GetPage(
      name: RouteName.bookmark,
      page: () => const BookmarkPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<BookmarkController>(() => BookmarkController());
      }),
    ),

    GetPage(
      name: RouteName.contactUs,
      page: () => const ContactUsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ContactUsController>(() => ContactUsController());
      }),
    ),

    GetPage(
      name: RouteName.rateApp,
      page: () => const RateAppPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RateAppController>(() => RateAppController());
      }),
    ),

    GetPage(
      name: RouteName.privacyPolicy,
      page: () => const PrivacyPolicyPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<PrivacyPolicyController>(() => PrivacyPolicyController());
      }),
    ),

    GetPage(
      name: RouteName.aboutUs,
      page: () => const AboutUsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AboutUsController>(() => AboutUsController());
      }),
    ),

    GetPage(
      name: RouteName.editProfile,
      page: () => const EditProfilePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<EditProfileController>(() => EditProfileController());
      }),
    ),

    GetPage(
      name: RouteName.addCategory,
      page: () => const AddCategoryPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AddCategoryController>(() => AddCategoryController());
      }),
    ),

    GetPage(
      name: RouteName.addVideo,
      page: () => const AddVideoPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AddVideoController>(() => AddVideoController());
      }),
    ),

    GetPage(
      name: RouteName.addPost,
      page: () => const AddPostPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AddPostController>(() => AddPostController());
      }),
    ),
  ];
}
