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
          "Explore",
          style: AppStyles.semibold(size: 16, AppColors.heartGrey),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: ListView.builder(
          itemCount: 20,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                controller.navigateToNewsDetails();
              },
              child: NewsCard(),
            );
          },
        ),
      ),
    );
  }
}
