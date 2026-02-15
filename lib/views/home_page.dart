import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/home_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:velocity_x/velocity_x.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var categoryList = [
      AppString.explore,
      AppString.entertainment,
      AppString.sports,
      AppString.politics,
      AppString.travel,
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const Drawer(),
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search_sharp)),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notification_add_outlined),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                color: AppColors.white,
                child: Obx(
                  () => Row(
                    children: List.generate(
                      categoryList.length,
                      (index) => Column(
                        children: [
                          TextButton(
                            onPressed: () {
                              controller.changeCurrentCategoryIndex(index);
                            },
                            child: Text(
                              categoryList[index].capitalized,
                              style: AppStyles.bold(
                                index == controller.currentSelectedCategoryIndex
                                    ? AppColors.primaryButton
                                    : AppColors.secondaryText,
                                size: 14,
                              ),
                            ),
                          ),
                          VxBox()
                              .size(30, 3)
                              .color(
                                index == controller.currentSelectedCategoryIndex
                                    ? AppColors.primaryButton
                                    : Colors.transparent,
                              )
                              .rounded
                              .make(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            10.heightBox,
            VxSwiper.builder(
              viewportFraction: 1.0,
              itemCount: 3,
              autoPlay: true,
              onPageChanged: (index) {
                controller.changeSwiperIndex(index);
              },
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    Container(color: Vx.randomPrimaryColor),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Obx(
                        () =>
                            VxBox(
                                  child: Text(
                                    categoryList[controller
                                            .currentSelectedCategoryIndex]
                                        .capitalized,
                                    style: AppStyles.regular(
                                      AppColors.white,
                                      size: 12,
                                    ),
                                  ),
                                )
                                .color(AppColors.primaryButton)
                                .padding(
                                  EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 6,
                                  ),
                                )
                                .roundedSM
                                .make(),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child:
                          VxBox(
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.favorite,
                                      color: AppColors.white,
                                      size: 14,
                                    ),
                                    4.widthBox,
                                    Text(
                                      "255",
                                      style: AppStyles.regular(
                                        AppColors.white,
                                        size: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                              .color(Colors.black26)
                              .padding(
                                EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 6,
                                ),
                              )
                              .roundedSM
                              .make(),
                    ),
                    Positioned(
                      left: 10,
                      right: 10,
                      bottom: 10,

                      child: Column(
                        children: [
                          Text(
                            'Lorem Ipsum: Why Placeholder Text is Still King in 2026'
                                .allWordsCapitilize(),
                            style: AppStyles.regular(AppColors.white),
                          ),
                          6.heightBox,
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize:
                                    MainAxisSize.min, // 🔑 THIS IS IMPORTANT
                                children: [
                                  const Icon(
                                    Icons.access_alarm,
                                    size: 14,
                                    color: AppColors.darkGrey,
                                  ),
                                  5.widthBox,
                                  Text(
                                    "20 April 25",
                                    style: TextStyle(
                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ).box.roundedSM.clip(Clip.hardEdge).make();
              },
            ),
            10.heightBox,

            // slider indicator dots
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => VxBox()
                      .size(index == controller.currentSwiperIndex ? 30 : 5, 5)
                      .rounded
                      .color(
                        index == controller.currentSwiperIndex
                            ? AppColors.sliderSelectDark
                            : AppColors.sliderDot,
                      )
                      .margin(const EdgeInsets.symmetric(horizontal: 4))
                      .make(),
                ),
              ),
            ),

            20.heightBox,
            Row(
              children: [
                VxBox()
                    .size(3, 20)
                    .color(AppColors.primaryButton)
                    .rounded
                    .make(),
                5.widthBox,

                Text(
                  AppString.popularNews,
                  style: AppStyles.semibold(AppColors.secondaryText, size: 14),
                ),
                const Spacer(),

                TextButton(
                  onPressed: () {},
                  child: Text(
                    AppString.viewAll,
                    style: AppStyles.regular(AppColors.primaryText, size: 14),
                  ),
                ),
              ],
            ),

            10.heightBox,

            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: 20,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  // height: 120,
                  // color: Vx.randomPrimaryColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade200,
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 2,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Margot Robbie had a good reason to the birds"
                                      .allWordsCapitilize(),
                                  style: AppStyles.bold(
                                    AppColors.primaryText,
                                    size: 12,
                                  ),
                                ),
                                10.heightBox,
                                VxBox(
                                      child: Obx(
                                        () => Text(
                                          categoryList[controller
                                                  .currentSelectedCategoryIndex]
                                              .capitalized,
                                          style: AppStyles.regular(
                                            const Color.fromARGB(
                                              255,
                                              82,
                                              81,
                                              81,
                                            ),
                                            size: 12,
                                          ),
                                        ),
                                      ),
                                    )
                                    .color(Colors.grey.shade400)
                                    .padding(
                                      const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 2,
                                      ),
                                    )
                                    .roundedSM
                                    .make(),
                              ],
                            ),
                          ),
                          10.widthBox,
                          Expanded(
                            child: VxBox().black.size(80, 80).roundedSM.make(),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.access_time,
                                size: 14,
                                color: Colors.grey,
                              ),
                              5.widthBox,
                              Text(
                                "20 April 25",
                                style: AppStyles.regular(Colors.grey, size: 12),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.favorite,
                                color: AppColors.white,
                                size: 14,
                              ),
                              4.widthBox,
                              Text(
                                "255",
                                style: AppStyles.regular(
                                  AppColors.white,
                                  size: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
