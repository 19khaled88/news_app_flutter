import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:new_app/controller/dashboard_controller.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:velocity_x/velocity_x.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final box = GetStorage();
  

  @override
  void initState() {
    super.initState();

    checkOnboardingAndAuth();
    // Future.delayed(const Duration(seconds: 3), () {
    //   Get.offAllNamed(RouteName.onboarding);
    // });
  }

  void checkOnboardingAndAuth() async {
    await Future.delayed(const Duration(seconds: 3));

    bool onboardingDone = box.read('onboardingDone') ?? false;

    // If onboarding not completed
    if (!onboardingDone) {
      Get.offAllNamed(RouteName.onboarding);
      return;
    }

    // Check Firebase authentication
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user != null) {

        // Logged in -> dashboard
        Get.offAllNamed(RouteName.dashboard);
      } else {
        // Not logged in -> login page
        Get.offAllNamed(RouteName.login);
      }
    });

    // if(onboardingDone){
    //   Get.offAllNamed(RouteName.login); // Already seen onboarding
    // }else{
    //   Get.offAllNamed(RouteName.onboarding); // First time
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const Spacer(),

            // TweenAnimationBuilder reliably zooms image
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.6, end: 1.0),
              duration: const Duration(seconds: 2),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },
              child: Image.asset(AppAssets.logo, width: 140),
            ),

            const Spacer(),

            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(seconds: 2),
              builder: (context, value, child) {
                return Opacity(opacity: value, child: child);
              },
              child: Text(
                AppString.poweredBy,
                style: AppStyles.regular(Colors.grey, size: 12.0),
              ),
            ),

            20.heightBox,
          ],
        ),
      ),
    );
  }
}
