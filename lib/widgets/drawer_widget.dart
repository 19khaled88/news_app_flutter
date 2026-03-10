import 'package:get/get.dart';
import 'package:new_app/controller/authentication_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:new_app/widgets/profile_button.dart';
import 'package:velocity_x/velocity_x.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var titleList = [
      AppString.bookmark,
      AppString.contactUs,
      AppString.rateApp,
      AppString.privacyPolicy,
      AppString.aboutUs,
    ];

    var titleColor = [
      AppColors.bookmarkCard,
      AppColors.contactCard,
      AppColors.rateCard,
      AppColors.privacyCard,
      AppColors.aboutCard,
    ];

    var iconList = [
      Icons.bookmarks_outlined,
      Icons.contacts_outlined,
      Icons.rate_review_outlined,
      Icons.privacy_tip_outlined,
      Icons.info_outline,
    ];
    return Drawer(
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Column(
        children: [
          56.heightBox,
          Image.asset(AppAssets.logo, width: 80),
          Text(
            AppString.poweredBy,
            style: AppStyles.regular(AppColors.black, size: 12),
          ),
          50.heightBox,
          ListView.builder(
            itemCount: titleList.length,
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              return ProfileButtons(
                onTap: () {

                  // 1. COLLAPSE THE DRAWER FIRST
                  Navigator.pop(context);

                  // 2. Find the controller that holds the user state
                  final authController = Get.find<AuthenticationController>();
                  // final authController = Get.put(AuthenticationController());

                  switch (index) {
                    case 0: // Bookmark
                      // 23. check if user is logged in
                      if (authController.user.value != null) {
                        Get.toNamed(RouteName.bookmark);
                      } else {
                        // 4. If not logged in, redirect to login or show a snackbar
                        Get.snackbar(
                          "Login Required",
                          "Please login to view your bookmarks.",
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: AppColors.primaryButton,
                          colorText: AppColors.white,
                          margin: const EdgeInsets.only(
                            bottom: 30,
                            left: 10,
                            right: 10,
                          ),
                          duration: const Duration(seconds: 2),
                        );
                        // Optional: Auto-navigate to login page
                        // Get.toNamed(RouteName.login);
                      }
                      break;
                    case 1: // contact us
                      Get.toNamed(RouteName.contactUs);
                      break;
                    case 2: // rate us
                      Get.toNamed(RouteName.rateApp);
                      break;
                    case 3: // privacy policy
                      Get.toNamed(RouteName.privacyPolicy);
                      break;
                    case 4: // about us
                      Get.toNamed(RouteName.aboutUs);
                      break;
                  }
                },
                title: titleList[index],
                icon: iconList[index],
                color: titleColor[index],
              );
            },
          ),
        ],
      ),
    );
  }
}
