import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:new_app/res/constants/constants.dart';

import 'package:new_app/res/routes/route_name.dart';

class AuthMiddleware extends GetMiddleware {
  // priority helps ordering multiple middlewares
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      // Show a snack
      Future.delayed(Duration.zero, () {
        Get.snackbar(
          'Login Required',
          'Please login to access this page.',
          snackPosition: SnackPosition.BOTTOM,
        );
      });

      return const RouteSettings(name: RouteName.login);
    }
    return null;
  }
}
