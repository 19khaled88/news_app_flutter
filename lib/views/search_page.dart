import 'package:get/get.dart';
import 'package:new_app/controller/search_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/widgets/custom_textField.dart';
import 'package:velocity_x/velocity_x.dart';

class SearchPage extends GetView<NewsSearchController> {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomTextField(
          controller: controller.searchController,
          hint: AppString.searchNews,
        ),
        actions: [
          IconButton(
            onPressed: () {
              controller.onCancelPressed();
            },
            icon: const Icon(Icons.close),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Transform.scale(scale: 3, child: const Icon(Icons.search)),
            30.heightBox,
            Text(
              textAlign: TextAlign.center,
              "You haven't search for any item yet. \nTry now - we will help you!",
              style: AppStyles.regular(size: 12, AppColors.secondaryText),
            ),
          ],
        ),
      ),
    );
  }
}
