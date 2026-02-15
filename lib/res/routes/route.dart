import 'package:new_app/controller/authentication_controller.dart';
import 'package:new_app/controller/home_controller.dart';
import 'package:new_app/controller/login_controller.dart';
import 'package:new_app/controller/onboarding_controller.dart';
import 'package:new_app/controller/sign_up_controller.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:get/get.dart';
import 'package:new_app/views/authentication_page.dart';
import 'package:new_app/views/home_page.dart';
import 'package:new_app/views/login_page.dart';
import 'package:new_app/views/onboarding_binding.dart';
import 'package:new_app/views/onboarding_page.dart';
import 'package:new_app/views/sign_up_page.dart';
import 'package:new_app/views/splash_page.dart';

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
      binding: BindingsBuilder((){
        Get.lazyPut<OnboardingController>(()=>OnboardingController());
      }),
    ),

     GetPage(
      name: RouteName.authentication,
      page: () => const AuthenticationPage(),
      binding: BindingsBuilder((){
        Get.lazyPut<AuthenticationController>(()=>AuthenticationController());
      }),
    ),

    GetPage(
      name: RouteName.login,
      page: () => const LoginPage(),
      binding: BindingsBuilder((){
        Get.lazyPut<LoginController>(()=>LoginController());
      }),
    ),

    GetPage(
      name: RouteName.signup,
      page: () => const SignUpPage(),
      binding: BindingsBuilder((){
        Get.lazyPut<SignUpController>(()=>SignUpController());
      }),
    ),

    GetPage(
      name: RouteName.home,
      page: () => const HomePage(),
      binding: BindingsBuilder((){
        Get.lazyPut<HomeController>(()=>HomeController());
      }),
    ),
  ];
}
