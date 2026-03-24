import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:new_app/controller/authentication_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:new_app/service/notification_service.dart';
import 'firebase_options.dart'; // Ensure path is correct

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Core Services
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  await GetStorage.init(); // initialize local storage

  // 2. State management
  // Inject this permanently so it's always ready
  Get.put(AuthenticationController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // request permission after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      NotificationService().requestNotificationPermission();
      NotificationService().firebaseInit();
      NotificationService().isTokenRefresh();

      NotificationService().getDeviceToken().then((value) {
        print('Device token : $value');
      });
    });
    // MaterialApp changed to GetMaterialApp
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppString.appName, // Using your constant here
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(color: AppColors.icon),
          backgroundColor: Colors.transparent,
          elevation: 0.0,
        ),
        fontFamily: AppFonts.regular,
        scaffoldBackgroundColor: AppColors.background,
        iconTheme: const IconThemeData(color: AppColors.icon),
      ),

      initialRoute: RouteName.splash,
      // Change routes to getPages
      getPages: AppRoutes.getRoutes(),
    );
  }
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();

  print("Background message received: ${message.messageId}");
}
