import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skilly88/app/core/const/icons_path.dart';
import 'package:skilly88/app/core/global/app_btn.dart';
import 'package:skilly88/app/core/global/custom_rich_text.dart';
import 'package:skilly88/app/core/global/custom_text.dart';
import 'package:skilly88/app/core/global/text_form_field.dart';
import 'package:skilly88/app/core/service/image/app_network_image_v2.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/global/spacing.dart';
import '../../../core/validation/validators/app_validators.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            verticalSpacing(80),
            // Logo
            Center(
              child: ResponsiveImage.svg(
                svgSource: IconsPath.logo,
                svgColor: AppColors.getBlackColor(context),
                height: 40.h,
              ),
            ),

            verticalSpacing(24),

            // Form
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    GlobalTextField(
                      controller: controller.email,
                      labelText: "Email",
                      hintText: "Enter your email here",
                      keyboardType: TextInputType.emailAddress,
                      validator: AppValidators.email,
                      autovalidateMode: AutovalidateMode.disabled,
                    ),
                    betweenSection(),
                    GlobalTextField(
                      controller: controller.password,
                      labelText: "Password",
                      hintText: "Enter your password here",
                      keyboardType: TextInputType.visiblePassword,
                      isHidden: true,
                      validator: AppValidators.password,
                      autovalidateMode: AutovalidateMode.disabled,
                    ),
                    betweenSectionV2(),

                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: controller.navigateToForgotPassEmail,
                        child: smallText(
                          context: context,
                          text: "Forgot your password?",
                          color: AppColors.getBlackColor(
                            context,
                          ).withValues(alpha: 60),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    verticalSpacing(40),
                    // Login button
                    Obx(
                      () => GlobalAppButton(
                        text: "Log In",
                        onTap: () => controller.login(),
                        isEnabled: !controller.isLoading.value,
                        isLoading: controller.isLoading.value,
                        backgroundColor: AppColors.getBlackColor(context),
                        textColor: AppColors.getWhiteColor(context),
                        borderRadius: 30,
                        height: 48.h,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            verticalSpacing(200),
            // Don't have an account?
            CustomRichText(
              firstText: "Don't have an account? ",
              secondText: "Sign Up",
              onTap: () => controller.navigateToRoleSelection(),
            ),
            verticalSpacing(20),
          ],
        ),
      ),
    );
  }
}
