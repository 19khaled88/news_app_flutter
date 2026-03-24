import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:new_app/controller/home_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/widgets/drawer_widget.dart';
import 'package:new_app/widgets/news_card.dart';
import 'package:velocity_x/velocity_x.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    HomeController controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const DrawerWidget(),
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              controller.goToSearchView();
            },
            icon: const Icon(Icons.search_sharp),
          ),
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
                      controller.categoryList.length,
                      (index) => Column(
                        children: [
                          TextButton(
                            onPressed: () {
                              controller.changeCurrentCategoryIndex(index);
                            },
                            child: Text(
                              controller.categoryList[index].capitalized,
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
            Obx(() {
              if (controller.swiperNews.isEmpty) {
                return const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              return VxSwiper.builder(
                viewportFraction: 1.0,
                itemCount: controller.swiperNews.length,
                autoPlay: true,
                onPageChanged: (index) {
                  controller.changeSwiperIndex(index);
                },
                itemBuilder: (context, index) {
                  final news = controller.swiperNews[index];

                  return Stack(
                    children: [
                      // Image
                      Positioned.fill(
                        child: Image.network(
                          news.image,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(color: Colors.grey[300]);
                          },
                        ),
                      ),

                      // overlay for readability
                      Positioned.fill(
                        child: Container(color: Colors.black.withOpacity(0.3)),
                      ),

                      // Category
                      Positioned(
                        top: 10,
                        left: 10,
                        child:
                            VxBox(
                                  child: Text(
                                    news.category.capitalized,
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

                      // Likes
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
                                        news.likesCount.toString(),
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

                      // Title + Date
                      Positioned(
                        left: 10,
                        right: 10,
                        bottom: 10,

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              news.title.allWordsCapitilize(),
                              style: AppStyles.regular(
                                AppColors.white,
                                size: 14,
                              ),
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
                                      DateFormat(
                                        'dd MMM yyyy',
                                      ).format(DateTime.parse(news.date)),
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
              );
            }),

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
                  onPressed: () {
                    controller.goToViewAll();
                  },
                  child: Text(
                    AppString.viewAll,
                    style: AppStyles.regular(AppColors.primaryText, size: 14),
                  ),
                ),
              ],
            ),

            10.heightBox,

            Obx(() {
              if (controller.newsList.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              return controller.swiperNews.isEmpty
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.article_outlined,
                          size: 40,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "No News Found",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.swiperNews.length,
                      itemBuilder: (BuildContext context, int index) {
                        final news = controller.swiperNews[index];

                        return GestureDetector(
                          onTap: () {
                            controller.navigateToNewsDetails(news.id ?? '');
                          },
                          child: NewsCard(news: news),
                        );
                      },
                    );
            }),
          ],
        ),
      ),
    );
  }
}
