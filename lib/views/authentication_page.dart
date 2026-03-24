import 'package:get/get.dart';
import 'package:new_app/controller/authentication_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:velocity_x/velocity_x.dart';

class AuthenticationPage extends GetView<AuthenticationController> {
  const AuthenticationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Spacer(),
            Image.asset(AppAssets.logo, width: 140),
            15.heightBox,
            Text(
              AppString.welcome,
              style: AppStyles.semibold(AppColors.primaryButton),
            ),

            Text(
              AppString.signInToContinue,
              style: AppStyles.regular(AppColors.secondaryText),
            ),
            Spacer(),

            Obx(
              () => controller.isLoading.value
                  ? const CircularProgressIndicator().centered().p16()
                  : VxBox(
                          child: Text(
                            AppString.signInGoogle,
                            style: AppStyles.regular(AppColors.white),
                          ),
                        )
                        .width(context.screenWidth - 20)
                        .color(AppColors.google)
                        .padding(
                          const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                        )
                        .rounded
                        .alignment(Alignment.center)
                        .make()
                        .onTap(() {
                          controller.loginWithGoogle();
                        }),
            ),
            10.heightBox,
            VxBox(
                  child: Text(
                    AppString.signInFb,
                    style: AppStyles.regular(AppColors.white),
                  ),
                )
                .width(context.screenWidth - 20)
                .color(AppColors.fb)
                .padding(
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                )
                .rounded
                .alignment(Alignment.center)
                .make(),

            const Spacer(),
            Text(
              AppString.dontHaveAccount,
              style: AppStyles.regular(AppColors.primaryButton),
            ),
            10.heightBox,
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  controller.navigateToLogin();
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.grey.shade300,
                  foregroundColor: Colors.black,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),

                  textStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(AppString.continueWithEmail),
              ),
            ),
            10.heightBox,
            Text(
              AppString.privacyPolicyTermsCondition,
              style: AppStyles.regular(AppColors.secondaryText, size: 12),
            ),
            10.heightBox,
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: AppString.privacyPolicy,
                    style: AppStyles.regular(
                      AppColors.secondaryButton,
                      size: 12,
                    ),
                  ),
                  TextSpan(
                    text: " and ",
                    style: AppStyles.regular(AppColors.secondaryText, size: 12),
                  ),
                  TextSpan(
                    text: AppString.termsConditions,
                    style: AppStyles.regular(
                      AppColors.secondaryButton,
                      size: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
