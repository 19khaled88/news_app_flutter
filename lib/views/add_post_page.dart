import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/add_post_controller.dart';
import 'package:velocity_x/velocity_x.dart';

class AddPostPage extends GetView<AddPostController> {
  const AddPostPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create News Post'),
        actions: [
          // IconButton(
          //   onPressed: () => controller.uploadPost(),
          //   icon: const Icon(Icons.check_circle, color: Colors.green),
          // ),
          Obx(() {
            // we 'read' the reactive variable here to satisfy Getx
            // This is the 'secret sauce' that fixes the error
            // If the form is NOT valid, show a revolving/pending icon

            final _ = controller.refreshTrigger.value;
            final path = controller.selectedImagePath.value;
            if (!controller.isFormValid) {
              return IconButton(
                onPressed: () {
                  Get.snackbar(
                    "Required",
                    "Please fill all fields and select an image",
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                icon: const Icon(
                  Icons.sync,
                  color: Colors.orange,
                ).shimmer(), // .shimmer() from VelocityX gives it a nice "moving" effect
              );
            }

            // If form IS valid, show the green check circle
            return IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 28,
              ),
            );
          }),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //1. Title Input
              'News Title'.text.semiBold.make().py8(),
              TextField(
                controller: controller.titleController,
                decoration: const InputDecoration(
                  hintText: 'Enter a catchy headline',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              // 2. type ( category ) dropdown
              'Category'.text.semiBold.make().py8(),
              Obx(() {
                if (controller.isCategoryLoading.value) {
                  return const LinearProgressIndicator(); // professional 'loading' look for a field
                }

                if (controller.categoryList.isEmpty) {
                  return 'No categories found. please create one first'
                      .text
                      .red500
                      .italic
                      .make();
                }

                return DropdownButtonFormField<String>(
                  isExpanded: true,
                  initialValue: controller.selectedType.value,
                  items: controller.categoryList.map((String categoryName) {
                    return DropdownMenuItem(
                      value: categoryName,
                      child: Text(categoryName),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) controller.selectedType.value = val;
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                );
              }),
              const SizedBox(height: 16),

              // 3. Date picker row
              "Publish Date".text.semiBold.make().py8(),
              Obx(
                () => ListTile(
                  tileColor: Colors.grey[100],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  leading: const Icon(Icons.calendar_today),
                  title: Text(
                    controller.selectedDate.value.toString().split(' ')[0],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  onTap: () => controller.pickDate(context),
                ),
              ),

              const SizedBox(height: 16),

              // 4. video link input
              'Video Link (Youtube/Cloudinary)'.text.semiBold.make().py8(),
              TextField(
                controller: controller.videoLinkController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.link),
                  hintText: 'https://...',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              // 5. details input (multi-line)
              "Full Content".text.semiBold.make().py8(),
              TextField(
                controller: controller.detailsController,
                maxLines: null,
                minLines: 5,
                keyboardType: TextInputType.multiline,
                decoration: const InputDecoration(
                  hintText: "Write the full story here...",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 24),

              // 6. news image section
              "News Image".text.semiBold.make().py8(),
              Obx(
                () => Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[400]!),
                  ),
                  child: controller.selectedImagePath.value.isEmpty
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.image,
                              size: 50,
                              color: Colors.grey,
                            ),
                            "Tap to select image".text.gray500.make(),
                          ],
                        ).onTap(() => controller.pickImage())
                      : Stack(
                          children: [
                            // Image Preview
                            Positioned.fill(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  File(controller.selectedImagePath.value),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            //change image button
                            Positioned(
                              top: 8,
                              right: 8,
                              child: GestureDetector(
                                onTap: () {
                                  controller.selectedImagePath.value = '';
                                },
                                child: CircleAvatar(
                                  backgroundColor: Colors.red,
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ).onTap(() => controller.pickImage()),
                ),
              ),

              const SizedBox(height: 24),
              Obx(
                () => ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.blueAccent,
                  ),
                  onPressed: controller.isLoading.value
                      ? null // Disable button while loading
                      : () => controller.uploadPost(),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : "Post news".text.white.bold.make(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
