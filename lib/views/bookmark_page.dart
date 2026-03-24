import 'package:get/get.dart';
import 'package:new_app/controller/bookmark_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/widgets/news_card.dart';

class BookmarkPage extends GetView<BookmarkController> {
  const BookmarkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppString.bookmark,
          style: AppStyles.semibold(size: 16, AppColors.black),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: ListView.builder(
          itemCount: controller.bookmarkedList.length,
          itemBuilder: (BuildContext context, int index) {
            final news = controller.bookmarkedList[index];
            return GestureDetector(
              onTap: () {
                controller.navigateToNewsDetails(news.id ?? '');
              },
              child: NewsCard(news: news),
            );
          },
        ),
      ),
    );
  }
}
