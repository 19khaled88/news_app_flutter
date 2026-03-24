import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/edit_profile_controller.dart';
import 'package:velocity_x/velocity_x.dart';

class EditProfilePage extends GetView<EditProfileController> {
  const EditProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: "Edit Profile".text.semiBold.make(),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            20.heightBox,
            _buildProfileImagePicker(),
            30.heightBox,
            _buildEditForm(),
            40.heightBox,
            _buildSaveButton(),
          ],
        ).p24(),
      ),
    );
  }

  Widget _buildProfileImagePicker() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        // Display Current Photo
        Obx(() {
              // check if user just picked a local image
              if (controller.selectedImagePath.value.isNotEmpty) {
                return CircleAvatar(
                  radius: 60,
                  backgroundImage: FileImage(
                    File(controller.selectedImagePath.value),
                  ),
                );
              }

              // check if a firestore/auth network image
              if (controller.profilePicUrl.value.isNotEmpty) {
                return CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(controller.profilePicUrl.value),
                );
              }

              // default placeholder if both are empty
              return CircleAvatar(
                radius: 60,
                backgroundColor: Colors.grey.shade200,
                child: const Icon(Icons.person, size: 60, color: Colors.grey),
              );
            })
            .p(4)
            .box
            .roundedFull
            .border(color: Colors.blueAccent, width: 2)
            .make(),

        // Change Photo Button
        CircleAvatar(
          radius: 18,
          backgroundColor: Colors.blueAccent,
          child: const Icon(Icons.camera_alt, size: 18, color: Colors.white),
        ).onTap(() {
          // Trigger Image Picker logic
          controller.pickProfileImage();
        }),
      ],
    ).centered();
  }

  Widget _buildEditForm() {
    return VStack([
      _customTextField(
        label: "Full Name",
        hint: "Enter your name",
        icon: Icons.person_outline,
        controller: controller.nameController,
      ),
      20.heightBox,
      _customTextField(
        label: "Email Address",
        hint: "Enter your email",
        icon: Icons.email_outlined,
        controller: controller.emailController,
        isReadOnly: true, // Emails are usually not editable for social logins
      ),
      20.heightBox,
      _customTextField(
        label: "Phone Number",
        hint: "Add your phone",
        icon: Icons.phone_android_outlined,
        controller: controller.phoneController,
      ),
    ]);
  }

  Widget _customTextField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool isReadOnly = false,
  }) {
    return VStack([
      label.text.semiBold.gray600.make().pOnly(left: 4, bottom: 8),
      VxTextField(
        controller: controller,
        readOnly: isReadOnly,
        fillColor: isReadOnly ? Colors.grey.shade100 : Colors.white,
        borderRadius: 12,
        borderType: VxTextFieldBorderType.roundLine,
        borderColor: Colors.grey.shade300,
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        hint: hint,
        contentPaddingLeft: 10,
      ),
    ]);
  }

  Widget _buildSaveButton() {
    return Obx(
      () => ElevatedButton(
        onPressed: controller.isUpdating.value
            ? null
            : () => controller.updateUserProfile(),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 55),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          backgroundColor: Colors.blueAccent,
        ),
        child: controller.isUpdating.value
            ? const CircularProgressIndicator(
                color: Colors.white,
              ).scale(scaleValue: 0.7)
            : "Update Profile".text.xl.white.semiBold.make(),
      ),
    );
  }
}
