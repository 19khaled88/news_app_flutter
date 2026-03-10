import 'package:get/get.dart';
import 'package:new_app/controller/sign_up_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/widgets/custom_textField.dart';
import 'package:velocity_x/velocity_x.dart';

class SignUpPage extends GetView<SignUpController> {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  AppString.signUp,
                  style: AppStyles.semibold(AppColors.black, size: 30),
                ),
                Text(
                  AppString.followSimple,
                  style: AppStyles.semibold(size: 14, AppColors.secondaryText),
                ),
                40.heightBox,
                CustomTextField(
                  controller: controller.nameController,
                  hint: AppString.nameHint,
                  label: AppString.name,
                ),
                CustomTextField(
                  controller: controller.emailController,
                  hint: AppString.emailHint,
                  label: AppString.email,
                ),
                CustomTextField(
                  controller: controller.passwordController,
                  hint: AppString.passwordHints,
                  label: AppString.password,
                  isPassword: true,
                ),

                30.heightBox,
                SizedBox(
                  width: context.screenWidth,
                  child: Obx(
                    () => ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        foregroundColor: AppColors.white,

                        backgroundColor: AppColors.primaryButton,
                      ),

                      onPressed: controller.isLoading.value
                          ? null
                          : () => controller.signUp(),
                      child: controller.isLoading.value
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(AppString.signUp),
                    ),
                  ),
                ),
                10.heightBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppString.alreadyHaveAccount,
                      style: AppStyles.regular(AppColors.secondaryText),
                    ),

                    TextButton(
                      onPressed: () {
                        controller.navigateToSignIn();
                      },
                      child: Text(
                        AppString.signIn,
                        style: AppStyles.bold(AppColors.secondaryButton),
                      ),
                    ),
                  ],
                ),

                10.heightBox,
                Center(
                  child: Text(
                    AppString.or,
                    style: AppStyles.regular(
                      AppColors.black,
                      size: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),

                10.heightBox,
                SizedBox(
                  width: context.screenWidth,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      foregroundColor: AppColors.white,

                      backgroundColor: AppColors.secondaryText,
                    ),
                    onPressed: () {
                      controller.navigateToAuthentication();
                    },
                    child: Text(AppString.signInWithSocialButton),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
