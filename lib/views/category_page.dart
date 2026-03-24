import 'package:get/get.dart';
import 'package:new_app/controller/category_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/widgets/category_item.dart';

class CategoryPage extends GetView<CategoryController> {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // var CategoryList = [
    //   AppString.entertainment,
    //   AppString.sports,
    //   AppString.politics,
    //   AppString.travel,
    // ];

    CategoryController controller = Get.put(CategoryController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          AppString.category,
          style: AppStyles.semibold(size: 16, AppColors.primaryText),
        ),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.categories.isEmpty) {
          return const Center(child: Text("No Categories found"));
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: controller.categories.length,
            itemBuilder: (BuildContext context, int index) {
              final category = controller.categories[index];
              return CategoryItem(
                title: category['name'] ?? 'No Name',
                image: category['imageUrl'],
              );
            },
          ),
        );
      }),
    );
  }
}
