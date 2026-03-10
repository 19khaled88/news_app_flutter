import 'package:get/get.dart';
import 'package:new_app/controller/video_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:velocity_x/velocity_x.dart';

class VideoPage extends GetView<VideoController> {
  const VideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    VideoController controller = Get.put(VideoController());

    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          AppString.videoArticles,
          style: AppStyles.semibold(size: 16, AppColors.primaryText),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.sort)),
          IconButton(onPressed: () {}, icon: Icon(Icons.refresh)),
        ],
      ),

      // body: Padding(
      //   padding: const EdgeInsets.symmetric(horizontal: 12.0),

      //   child: ListView.builder(
      //     itemCount: 10,
      //     itemBuilder: (BuildContext context, int index) {

      //       return GestureDetector(
      //         onTap: () {
      //           controller.onVideoArticleTapped();
      //         },
      //         child: Container(
      //           clipBehavior: Clip.hardEdge,
      //           decoration: BoxDecoration(
      //             borderRadius: BorderRadius.circular(8),
      //             color: AppColors.white,
      //           ),
      //           margin: const EdgeInsets.only(bottom: 8),

      //           height: 200,
      //           child: Column(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Container(
      //                 alignment: Alignment.center,
      //                 color: Colors.green,
      //                 height: 130,
      //                 width: context.screenWidth,
      //                 child: Stack(
      //                   children: [
      //                     Transform.scale(
      //                       scale: 2,
      //                       child: const Icon(
      //                         Icons.play_circle,
      //                         color: Colors.white,
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //               10.heightBox,
      //               Padding(
      //                 padding: const EdgeInsets.symmetric(horizontal: 12.0),
      //                 child: Column(
      //                   crossAxisAlignment: CrossAxisAlignment.start,
      //                   children: [
      //                     Text(
      //                       "Apple M1 Mac review: time to calibrate"
      //                           .allWordsCapitilize(),
      //                       style: AppStyles.semibold(
      //                         size: 14,
      //                         AppColors.black,
      //                       ),
      //                     ),
      //                     5.heightBox,
      //                     Row(
      //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                       children: [
      //                         Row(
      //                           children: [
      //                             Icon(
      //                               Icons.calendar_today_outlined,
      //                               color: AppColors.secondaryText,
      //                               size: 14,
      //                             ),
      //                             5.widthBox,
      //                             Text(
      //                               "20 April, 25",

      //                               style: AppStyles.regular(
      //                                 AppColors.secondaryText,
      //                                 size: 12,
      //                               ),
      //                             ),
      //                           ],
      //                         ),
      //                         10.widthBox,
      //                         Row(
      //                           children: [
      //                             Icon(
      //                               Icons.favorite,
      //                               color: AppColors.secondaryText,
      //                               size: 14,
      //                             ),
      //                             5.widthBox,
      //                             Text(
      //                               "255",

      //                               style: AppStyles.regular(
      //                                 AppColors.secondaryText,
      //                                 size: 12,
      //                               ),
      //                             ),
      //                           ],
      //                         ),
      //                       ],
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ],
      //           ),
      //         ),
      //       );
      //     },
      //   ),
      // ),
      body: StreamBuilder(
        stream: controller.videoStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return 'Something went wrong'.text.make().centered();
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator().centered();
          }

          final docs = snapshot.data!.docs;

          // 1. Check if the list is empty
          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.article_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  10.heightBox,
                  "No Content Found".text.xl.color(Colors.grey).semiBold.make(),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              var data = docs[index].data() as Map<String, dynamic>;

              return GestureDetector(
                onTap: () => controller.onVideoArticleTapped(docs[index]),
                child: Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Video thumbnail section
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.network(
                            data['thumbnail'] ??
                                '', // cloudinary URL from firestore
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(color: Colors.grey, height: 160),
                          ),

                          // glassy play button Overlay
                          const Icon(
                            Icons.play_circle_fill,
                            color: Colors.white,
                            size: 50,
                            shadows: [
                              Shadow(blurRadius: 10, color: Colors.black54),
                            ],
                          ),
                        ],
                      ),

                      // text content section
                      VStack([
                        (data['title'] ?? 'No Title')
                            .toString()
                            .allWordsCapitilize()
                            .text
                            .semiBold
                            .size(15)
                            .maxLines(2)
                            .ellipsis
                            .make(),
                        8.heightBox,
                        HStack([
                          const Icon(
                            Icons.calendar_today_outlined,
                            color: AppColors.secondaryText,
                            size: 14,
                          ),
                          5.widthBox,
                          (data['date'] ?? 'Recent')
                              .toString()
                              .text
                              .size(12)
                              .color(AppColors.secondaryText)
                              .make(),
                          const Spacer(),
                          const Icon(
                            Icons.remove_red_eye_outlined,
                            color: AppColors.secondaryText,
                            size: 14,
                          ),
                          5.widthBox,
                          (data['views'] ?? '0')
                              .toString()
                              .text
                              .size(12)
                              .color(AppColors.secondaryText)
                              .make(),
                        ]),
                      ]).p12(),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
