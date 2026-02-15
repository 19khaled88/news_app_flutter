import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/onboarding_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:velocity_x/velocity_x.dart';

class OnboardingPage extends GetView<OnboardingController> {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: PageView.builder(
        controller: controller.pageController,
        itemCount: 3,
        onPageChanged: (value) => controller.changeIndex(value),
        itemBuilder: (context, index) {
          return Container(
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(
                    index == 0
                        ? AppAssets.onboard1
                        : index == 1
                        ? AppAssets.onboard2
                        : AppAssets.onboard3,
                    width: 250,
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),

                    child: Column(
                      children: [
                        Text(
                          AppString.boardingTitles[index],
                          style: AppStyles.semibold(Colors.black, size: 16),
                        ),
                        10.heightBox,
                        VxBox()
                            .size(100, 5)
                            .color(AppColors.primaryButton)
                            .rounded
                            .make(),
                        10.heightBox,
                        Text(
                          AppString.boardingDescriptions[index],
                          style: AppStyles.regular(
                            const Color.fromARGB(255, 81, 78, 78),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              style: TextButton.styleFrom(),
              onPressed: () {
                controller.onContinueOrSkipPressed();
              },
              child: Text(
                AppString.skip,
                style: AppStyles.semibold(Colors.black),
              ),
            ),
            Obx(
              () => Row(
                children: List.generate(
                  3,
                  (index) => VxBox()
                      .size(index == controller.currentIndex ? 20 : 5, 5)
                      .rounded
                      .color(
                        index == controller.currentIndex
                            ? AppColors.primaryButton
                            : AppColors.sliderDot,
                      )
                      .margin(const EdgeInsets.symmetric(horizontal: 4))
                      .make(),
                ),
              ),
            ),

            // Next arrow or Continue
            Obx(
              () => controller.currentIndex < 2
                  ? IconButton(
                      onPressed: () {
                        controller.changePage(controller.currentIndex + 1);
                      },
                      icon: const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.lightText,
                      ),
                    )
                  : TextButton(
                      onPressed: () {
                        controller.onContinueOrSkipPressed();
                      },
                      child: Text(
                        AppString.continueText,
                        style: AppStyles.semibold(AppColors.primaryButton),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
