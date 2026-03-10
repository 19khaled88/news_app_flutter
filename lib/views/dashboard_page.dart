import 'package:get/get.dart';
import 'package:new_app/controller/dashboard_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/views/category_page.dart';
import 'package:new_app/views/home_page.dart';
import 'package:new_app/views/profile_page.dart';
import 'package:new_app/views/video_page.dart';
import 'package:new_app/widgets/navbar_button.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    var navbarTitleList = [
      AppString.home,
      AppString.category,
      AppString.video,
      AppString.profile,
    ];
    var iconList = [
      Icons.home_outlined,
      Icons.category_outlined,
      Icons.videocam_outlined,
      Icons.person_outline,
    ];

    return Scaffold(
      body: PageView(
        controller: controller.pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          const HomePage(),
          CategoryPage(),
          VideoPage(),
          ProfilePage(),
        ],
      ),
      bottomNavigationBar: Obx(
        () => Container(
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: List.generate(
              4,
              (index) => Expanded(
                child: NavbarButton(
                  title: navbarTitleList[index],
                  icon: iconList[index],
                  isActive: controller.currentNavIndex == index,
                  color: AppColors.primaryButton,
                  onPressed: () {
                    controller.currentNavIndex = index;
                    controller.pageController.jumpToPage(index);
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
