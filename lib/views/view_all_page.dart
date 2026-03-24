import 'package:get/get.dart';
import 'package:new_app/controller/view_all_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/widgets/news_card.dart';

class ViewAllPage extends GetView<ViewAllController> {
  const ViewAllPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "All News",
          style: AppStyles.semibold(size: 16, AppColors.heartGrey),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Obx(() {
          if (controller.newsList.isEmpty) {
            return const Center(
              child: Text(
                "No News found",
                style: TextStyle(color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: controller.newsList.length,
            itemBuilder: (BuildContext context, int index) {
              final news = controller.newsList[index];
              return GestureDetector(
                onTap: () {
                  controller.navigateToNewsDetails(news.id ?? '');
                },
                child: NewsCard(news: news),
              );
            },
          );
        }),
      ),
    );
  }
}
