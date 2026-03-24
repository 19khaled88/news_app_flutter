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

      body: Obx((){
        if(controller.isLoading.value){
          return const CircularProgressIndicator().centered();
        }

        if(controller.newsList.isEmpty){

          return _buildEmptyState();
        }
        return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
            // itemCount: docs.length,
            itemCount: controller.newsList.length,
            itemBuilder: (context, index) {
              // 1. get the raw data from map
              // var data = docs[index].data() as Map<String, dynamic>;

              final news = controller.newsList[index];
            

              return GestureDetector(
                onTap: () => controller.navigateToNewsDetails(news.id ?? ''),
                // onTap: () => controller.onVideoArticleTapped(docs[index]),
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
                            news.videoLink ??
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
                        (news.title ?? 'No Title')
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
                          (news.date ?? 'Recent')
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
                          (news.views ?? '0')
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
      })



      
      // body: StreamBuilder(
      //   stream: controller.videoStream,
      //   builder: (context, snapshot) {
      //     if (snapshot.hasError) {
      //       return 'Something went wrong'.text.make().centered();
      //     }
      //     if (snapshot.connectionState == ConnectionState.waiting) {
      //       return const CircularProgressIndicator().centered();
      //     }

      //     final docs = snapshot.data!.docs;

      //     // 1. Check if the list is empty
      //     if (docs.isEmpty) {
      //       return Center(
      //         child: Column(
      //           mainAxisAlignment: MainAxisAlignment.center,
      //           children: [
      //             Icon(
      //               Icons.article_outlined,
      //               size: 80,
      //               color: Colors.grey[400],
      //             ),
      //             10.heightBox,
      //             "No Content Found".text.xl.color(Colors.grey).semiBold.make(),
      //           ],
      //         ),
      //       );
      //     }

      //     return ListView.builder(
      //       padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
      //       // itemCount: docs.length,
      //       itemCount: controller.newsList.length,
      //       itemBuilder: (context, index) {
      //         // 1. get the raw data from map
      //         var data = docs[index].data() as Map<String, dynamic>;

      //         var news = controller.newsList[index];
            

      //         return GestureDetector(
      //           onTap: () => controller.navigateToNewsDetails(news.id ?? ''),
      //           // onTap: () => controller.onVideoArticleTapped(docs[index]),
      //           child: Container(
      //             clipBehavior: Clip.hardEdge,
      //             decoration: BoxDecoration(
      //               borderRadius: BorderRadius.circular(12),
      //               color: AppColors.white,
      //               boxShadow: [
      //                 BoxShadow(
      //                   color: Colors.black12,
      //                   blurRadius: 5,
      //                   spreadRadius: 1,
      //                 ),
      //               ],
      //             ),
      //             margin: const EdgeInsets.only(bottom: 12),
      //             child: Column(
      //               crossAxisAlignment: CrossAxisAlignment.start,
      //               children: [
      //                 // Video thumbnail section
      //                 Stack(
      //                   alignment: Alignment.center,
      //                   children: [
      //                     Image.network(
      //                       data['thumbnail'] ??
      //                           '', // cloudinary URL from firestore
      //                       height: 160,
      //                       width: double.infinity,
      //                       fit: BoxFit.cover,
      //                       errorBuilder: (context, error, stackTrace) =>
      //                           Container(color: Colors.grey, height: 160),
      //                     ),

      //                     // glassy play button Overlay
      //                     const Icon(
      //                       Icons.play_circle_fill,
      //                       color: Colors.white,
      //                       size: 50,
      //                       shadows: [
      //                         Shadow(blurRadius: 10, color: Colors.black54),
      //                       ],
      //                     ),
      //                   ],
      //                 ),

      //                 // text content section
      //                 VStack([
      //                   (data['title'] ?? 'No Title')
      //                       .toString()
      //                       .allWordsCapitilize()
      //                       .text
      //                       .semiBold
      //                       .size(15)
      //                       .maxLines(2)
      //                       .ellipsis
      //                       .make(),
      //                   8.heightBox,
      //                   HStack([
      //                     const Icon(
      //                       Icons.calendar_today_outlined,
      //                       color: AppColors.secondaryText,
      //                       size: 14,
      //                     ),
      //                     5.widthBox,
      //                     (data['date'] ?? 'Recent')
      //                         .toString()
      //                         .text
      //                         .size(12)
      //                         .color(AppColors.secondaryText)
      //                         .make(),
      //                     const Spacer(),
      //                     const Icon(
      //                       Icons.remove_red_eye_outlined,
      //                       color: AppColors.secondaryText,
      //                       size: 14,
      //                     ),
      //                     5.widthBox,
      //                     (data['views'] ?? '0')
      //                         .toString()
      //                         .text
      //                         .size(12)
      //                         .color(AppColors.secondaryText)
      //                         .make(),
      //                   ]),
      //                 ]).p12(),
      //               ],
      //             ),
      //           ),
      //         );
      //       },
      //     );
      //   },
      // ),
    );
  }


  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.article_outlined, size: 80, color: Colors.grey[400]),
        10.heightBox,
        "No Content Found".text.xl.color(Colors.grey).semiBold.make(),
      ],
    ).centered();
  }
}
