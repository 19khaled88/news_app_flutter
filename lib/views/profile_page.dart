import 'package:get/get.dart';
import 'package:new_app/controller/authentication_controller.dart';
import 'package:new_app/controller/profile_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:new_app/widgets/profile_button.dart';
import 'package:velocity_x/velocity_x.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    ProfileController controller = Get.put(ProfileController());

    var titleList = [
      AppString.bookmark,
      AppString.darkMode,
      AppString.getNotification,
      AppString.contactUs,
      AppString.rateApp,
      AppString.privacyPolicy,
      AppString.aboutUs,
    ];

    var titleColor = [
      AppColors.bookmarkCard,
      AppColors.darkModeCard,
      AppColors.notificationCard,
      AppColors.contactCard,
      AppColors.rateCard,
      AppColors.privacyCard,
      AppColors.aboutCard,
    ];

    var iconList = [
      Icons.bookmark_outline,
      Icons.dark_mode_outlined,
      Icons.notifications_outlined,
      Icons.contacts_outlined,
      Icons.rate_review_outlined,
      Icons.privacy_tip_outlined,
      Icons.info_outline,
    ];
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(AppString.profile),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dynamic user section
              Obx(() {
                if (controller.isLoading.value) {
                  return CircularProgressIndicator().centered();
                }
                final user = controller.user.value;

                String name = controller.userData['name'] ?? "No Name";
                String photo = controller.userData['photoUrl'] ?? "";
                String email = controller.userData['email'] ?? "No Email";

                if (user == null) {
                  // show login button if NO user is logged in
                  return ProfileButtons(
                    onTap: () => controller.navigateToLogin(),
                    title: AppString.login,
                    icon: Icons.person_outline,
                    color: AppColors.loginCard,
                  );
                } else {
                  // show profile info if user IS logged in
                  return VxBox(
                    child: HStack([
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                              radius: 35,
                              backgroundImage: photo.isNotEmpty
                                  ? NetworkImage(photo)
                                  : null,
                              backgroundColor: AppColors.primaryButton
                                  .withOpacity(0.1),
                            ).p(2)
                            ..box.roundedFull.border(
                              color: Colors.blueAccent.withOpacity(0.3),
                            ),

                          // small edit Indicator
                          const CircleAvatar(
                            radius: 12,
                            backgroundColor: Colors.blueAccent,
                            child: Icon(
                              Icons.edit,
                              size: 14,
                              color: Colors.white,
                            ),
                          ).offset(offset: Offset(0, 0)),
                        ],
                      ),
                      15.widthBox,
                      VStack([
                        name.text.semiBold.size(18).make(),
                        5.heightBox,
                        email.text.color(AppColors.secondaryText).make(),
                      ]).expand(),
                      // logout button
                      IconButton(
                        onPressed: () => _showLogoutDialog(context),
                        icon: const Icon(
                          Icons.logout_rounded,
                          color: Colors.redAccent,
                          size: 26,
                        ),
                        tooltip: 'Logout',
                      ).pOnly(left: 8),
                    ]).p20(),
                  ).white.rounded.shadowLg.make().onTap(() {
                    // optional: navigate to edit profile
                    Get.toNamed(RouteName.editProfile);
                  }).p16();
                }
              }),

              10.heightBox,
              // --- Admin section ( conditional) ---
              Obx(() {
                // bool isAdmin = controller.user.value?.isAdmin ?? false;
                final user = controller.user.value;
                if (user != null) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      20.heightBox,
                      "Admin Tools".text.semiBold
                          .color(AppColors.darkGrey)
                          .size(16)
                          .make()
                          .pOnly(left: 4),
                      10.heightBox,
                      _buildAdminGrid(),
                    ],
                  );
                }
                return const SizedBox.shrink();
              }),
              10.heightBox,
              Text(
                AppString.generalSettings,
                style: AppStyles.semibold(AppColors.darkGrey, size: 16),
              ).pOnly(left: 4),
              10.heightBox,
              ListView.builder(
                shrinkWrap: true,
                itemCount: titleList.length,
                itemBuilder: (BuildContext context, int index) {
                  return ProfileButtons(
                    onTap: () {
                      final authController =
                          Get.find<AuthenticationController>();
                      // final authController = Get.put(AuthenticationController());

                      switch (index) {
                        case 0:
                          if (authController.user.value != null) {
                            Get.toNamed(RouteName.bookmark);
                          } else {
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
                          }
                          break;
                        case 3: // contact us
                          Get.toNamed(RouteName.contactUs);
                          break;
                        case 4: // contact us
                          Get.toNamed(RouteName.rateApp);
                          break;
                        case 5: // contact us
                          Get.toNamed(RouteName.privacyPolicy);
                          break;
                        case 6: // contact us
                          Get.toNamed(RouteName.aboutUs);
                          break;
                      }
                    },
                    isSwitch: index == 1 || index == 2 ? true : false,
                    title: titleList[index],
                    icon: iconList[index],
                    color: titleColor[index],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper to build the Admin Grid
  Widget _buildAdminGrid() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 3,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        childAspectRatio: 1.2, // Adjusted for better icon/text spacing
        children: [
          _adminTile(
            Icons.category_outlined,
            "Add Category",
            () => Get.toNamed(RouteName.addCategory),
          ),
          _adminTile(
            Icons.post_add_rounded,
            "Post News",
            () => Get.toNamed(RouteName.addPost),
          ),
          _adminTile(
            Icons.video_call_outlined,
            "Add Video",
            () => Get.toNamed(RouteName.addVideo),
          ),
        ],
      ).p8(),
    );
  }

  Widget _adminTile(IconData icon, String title, VoidCallback onTap) {
    return Material(
      color: Colors.transparent, // Required so it doesn't block the box color
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        splashColor: Colors.blueAccent.withOpacity(0.1), // The "wave" color
        highlightColor: Colors.blueAccent.withOpacity(0.05), // Holding color
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.blueAccent, size: 28),
            6.heightBox,
            title.text.size(11).semiBold.center.make(),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsetsGeometry.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min, // wrap content
            children: [
              // Icon header
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.red.withOpacity(0.1),
                child: const Icon(
                  Icons.logout_rounded,
                  color: Colors.redAccent,
                  size: 30,
                ),
              ),
              const SizedBox(height: 20),

              // title & description
              const Text(
                'Sign Out',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                "Are you sure you want to sign out of WNews? You will need to login again to access your bookmarks.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 14, height: 1.4),
              ),
              const SizedBox(height: 30),

              // action buttons
              Row(
                children: [
                  // cancel button
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),

                  // confirm button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        controller.logout();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Sign Out",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
      transitionCurve: Curves.easeInOutBack, // smooth pop-in animation
    );
  }
}
