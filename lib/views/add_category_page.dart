import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:new_app/controller/add_category_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:velocity_x/velocity_x.dart';

class AddCategoryPage extends GetView<AddCategoryController> {
  const AddCategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure controller is initialized
    // final controller = Get.put(AddCategoryController());
    if(!Get.isRegistered<AddCategoryController>()){
      Get.put(AddCategoryController());
    }

    return Scaffold(
      appBar: AppBar(title: Text('Add New Category'), centerTitle: true),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              "Category Details".text.semiBold.size(18).make(),
              20.heightBox,

              // ---- Image Picker section----
              Center(
                child: Obx(
                  () => GestureDetector(
                    onTap: () => _showImageSourceSheet(context, controller),
                    child: controller.selectedImagePath.isEmpty
                        ? VxBox(
                                child: VStack(
                                  [
                                    const Icon(
                                      Icons.add_a_photo_outlined,
                                      size: 40,
                                      color: Colors.grey,
                                    ),
                                    10.heightBox,
                                    "Upload Category Image".text
                                        .color(Colors.grey)
                                        .make(),
                                  ],
                                  crossAlignment: CrossAxisAlignment.center,
                                ).centered(),
                              )
                              .width(context.screenWidth)
                              .height(200)
                              .border(
                                color: Colors.grey.withOpacity(0.5),
                                style: BorderStyle.solid,
                              )
                              .rounded
                              .make()
                        : Stack(
                            children: [
                              Image.file(
                                File(controller.selectedImagePath.value),
                                width: context.screenWidth,
                                height: 200,
                                fit: BoxFit.cover,
                              ),
                              Positioned(
                                top: 10,
                                right: 10,
                                child:
                                    const Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                    ).circle(
                                      backgroundColor: Colors.black54,
                                      radius: 15,
                                    ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
              30.heightBox,

              // --- Name Input ---
              "Category Name".text.semiBold.make().pOnly(left: 4),
              10.heightBox,
              TextField(
                controller: controller.categoryNameController,
                decoration: InputDecoration(
                  hintText: "e.g. Technology, Sports...",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.label_outline),
                ),
              ),

              40.heightBox,

              // --- Save Button ---
              Obx(() => SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: controller.isLoading.value 
                    ? null 
                    : () => controller.saveCategoryWithImage(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryButton,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : "Save Category".text.white.bold.size(16).make(),
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }

  // --- Image Source Selection (Camera or Gallery) ---
  void _showImageSourceSheet(
    BuildContext context,
    AddCategoryController controller,
  ) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () async {
                final picker = ImagePicker();
                final pickedFile = await picker.pickImage(
                  source: ImageSource.gallery,
                );
                if (pickedFile != null) {
                  controller.selectedImagePath.value = pickedFile.path;
                  Get.back();
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () async {
                final picker = ImagePicker();
                final pickedFile = await picker.pickImage(
                  source: ImageSource.camera,
                );
                if (pickedFile != null) {
                  controller.selectedImagePath.value = pickedFile.path;
                  Get.back();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
