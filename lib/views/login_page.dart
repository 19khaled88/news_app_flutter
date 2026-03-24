import 'package:get/get.dart';
import 'package:new_app/controller/login_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/widgets/custom_textField.dart';
import 'package:velocity_x/velocity_x.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.grey.shade200,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                controller.navigateToHomePage();
              },
              child: Text(
                AppString.continueAsGuest,
                style: AppStyles.regular(
                  AppColors.secondaryButton,
                  size: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  AppString.login,
                  style: AppStyles.semibold(AppColors.black, size: 30),
                ),
                Text(
                  AppString.followSimple,
                  style: AppStyles.semibold(size: 14, AppColors.secondaryText),
                ),
                40.heightBox,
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
                Obx(
                  () => SizedBox(
                    width: context.screenWidth,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        foregroundColor: AppColors.white,

                        backgroundColor: AppColors.primaryButton,
                      ),
                      onPressed: controller.isLoading.value
                          ? null
                          : () => controller.loginUser(),
                      child: controller.isLoading.value
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(AppString.login),
                    ),
                  ),
                ),
                10.heightBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppString.dontHaveAccount,
                      style: AppStyles.regular(AppColors.secondaryText),
                    ),

                    TextButton(
                      onPressed: () {
                        controller.navigateToSignUp();
                      },
                      child: Text(
                        AppString.signUp,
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
