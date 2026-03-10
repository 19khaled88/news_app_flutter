import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:new_app/controller/news_details_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/widgets/category_card.dart';
import 'package:new_app/widgets/news_card.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class NewDetailsPage extends GetView<NewsDetailsController> {
  const NewDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Obx(
            () => Container(
              alignment: Alignment.topCenter,
              height: context.screenHeight * 0.35,
              width: double.infinity,
              color: Colors.red,
              child: Image.network(
                controller.newsData['image'] ?? '', //Cloudinary/firebase url
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey,
                  child: Icon(Icons.broken_image),
                ),
              ),
            ),
          ),

          SingleChildScrollView(
            controller: controller.scrollController,
            child: Container(
              color: AppColors.white,
              margin: EdgeInsets.only(top: context.screenHeight * 0.3),
              padding: EdgeInsets.fromLTRB(12, 12, 12, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.heightBox,
                  Row(
                    children: [
                      CategoryCard(
                        title: controller.newsData['category'] ?? "General",
                        color: AppColors.lightText.withOpacity(0.5),
                        textColor: AppColors.primaryText,
                      ),
                      const Spacer(),

                      // Favorite Button
                      Obx(
                        () => IconButton(
                          onPressed: () {
                            // Access the ID from your newsData map
                            String currentDocId = controller.newsData['id'] ?? '';
                            
                            controller.handleProtectionAction(
                              'favorite',
                              currentDocId,
                            );
                            // controller.toggleFavorite(controller.newsData['id']);
                          },
                          // icon: const Icon(Icons.favorite_outline),
                          icon: Icon(
                            controller.isFavorite.value
                                ? Icons.favorite
                                : Icons.favorite_outline,
                            color: controller.isFavorite.value
                                ? Colors.red
                                : Colors.black,
                          ),
                        ),
                      ),

                      // Bookmark Button
                      Obx(
                        () => IconButton(
                          onPressed: () {
                            String currentDocId =
                                controller.newsData['id'] ?? '';
                            controller.handleProtectionAction(
                              'bookmark',
                              currentDocId,
                            );
                          },
                          icon: Icon(
                            controller.isBookmarked.value
                                ? Icons.bookmark
                                : Icons.bookmark_outline,
                            color: controller.isBookmarked.value
                                ? Colors.blue
                                : Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  10.heightBox,
                  Row(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            color: AppColors.secondaryText,
                            size: 14,
                          ),
                          5.widthBox,
                          Text(
                            // controller.newsData['date'] ?? "Recent",
                            controller.newsData['date'] != null
                                ? DateFormat('dd MMMM, yyyy').format(
                                    DateTime.parse(controller.newsData['date']),
                                  )
                                : "Recent",
                            style: AppStyles.regular(
                              AppColors.secondaryText,
                              size: 12,
                            ),
                          ),
                        ],
                      ),
                      10.widthBox,
                      Row(
                        children: [
                          Icon(
                            Icons.speed,
                            color: AppColors.secondaryText,
                            size: 14,
                          ),
                          5.widthBox,
                          Text(
                            "1 min read",

                            style: AppStyles.regular(
                              AppColors.secondaryText,
                              size: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  10.heightBox,
                  Text(
                    (controller.newsData['title'] ?? "No Title"),
                    style: AppStyles.semibold(AppColors.primaryText, size: 14),
                  ),
                  10.heightBox,
                  VxBox()
                      .size(context.screenWidth * 0.4, 5)
                      .rounded
                      .color(AppColors.primaryButton)
                      .make(),
                  10.heightBox,

                  10.heightBox,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.remove_red_eye,
                            color: AppColors.secondaryText,
                            size: 14,
                          ),
                          5.widthBox,
                          Text(
                            "${controller.newsData['views']} Views",
                            style: AppStyles.regular(
                              AppColors.secondaryText,
                              size: 12,
                            ),
                          ),
                        ],
                      ),
                      10.widthBox,
                      Row(
                        children: [
                          Icon(
                            Icons.favorite,
                            color: AppColors.heartGrey,
                            size: 14,
                          ),
                          5.widthBox,
                          Text(
                            "${controller.newsData['likesCount']} People like this",
                            style: AppStyles.regular(
                              AppColors.secondaryText,
                              size: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  20.heightBox,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Part 1: first 50%
                      Text(
                        controller.contentPart1,
                        textAlign: TextAlign.justify,
                        style: AppStyles.regular(
                          AppColors.secondaryText,
                          size: 14,
                        ),
                      ),
                      20.heightBox,

                      // video segment
                      if (controller.newsData['videoLink'] != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 200,
                            width: double.infinity,
                            color: Colors.black,
                            child: YoutubePlayer(
                              controller: controller.ytController,
                              showVideoProgressIndicator: true,
                              progressIndicatorColor: Colors.red,
                              onReady: () {
                                print('Player is ready');
                              },
                            ),
                          ),
                        ),

                      20.heightBox,

                      // Part 2: remaining 50%
                      Text(
                        controller.contentPart2,
                        textAlign: TextAlign.justify,
                        style: AppStyles.regular(
                          AppColors.secondaryText,
                          size: 14,
                        ),
                      ),
                    ],
                  ),
                  20.heightBox,
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryButton,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                    icon: const Icon(
                      Icons.chat_bubble_outline,
                      color: Colors.white,
                    ),

                    onPressed: () => controller.showCommentSheet(),
                    label: Text(
                      AppString.comment,
                      style: AppStyles.regular(AppColors.white),
                    ),
                  ),
                  20.heightBox,
                  Text(
                    "You may also like".allWordsCapitilize(),
                    style: AppStyles.semibold(AppColors.primaryText, size: 14),
                  ),
                  10.heightBox,
                  VxBox()
                      .size(context.screenWidth * 0.4, 5)
                      .rounded
                      .color(AppColors.primaryButton)
                      .make(),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 5,
                    itemBuilder: (BuildContext context, int index) {
                      return const NewsCard();
                    },
                  ),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Obx(
              () => AnimatedOpacity(
                opacity: controller.showAppBarIcons.value ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: IgnorePointer(
                  ignoring: !controller.showAppBarIcons.value,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          controller.navigateBackFromNewsDetails();
                        },
                        icon: Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.white,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.share, color: AppColors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
