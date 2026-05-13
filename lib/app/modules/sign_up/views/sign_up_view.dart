import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skilly88/app/core/const/icons_path.dart';
import 'package:skilly88/app/core/global/app_btn.dart';
import 'package:skilly88/app/core/global/custom_rich_text.dart';
import 'package:skilly88/app/core/global/text_form_field.dart';
import 'package:skilly88/app/core/service/image/app_network_image_v2.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/global/spacing.dart';
import '../../../core/validation/validators/app_validators.dart';
import '../controllers/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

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
                height: 60.h,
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
                      controller: controller.name,
                      labelText: "Full Legal Name",
                      hintText: "Enter your full name here",
                      keyboardType: TextInputType.name,
                      validator: (val) =>
                          val!.isEmpty ? "Name is required" : null,
                    ),
                    betweenSection(),
                    GlobalTextField(
                      controller: controller.email,
                      labelText: "Email",
                      hintText: "Enter your email here",
                      keyboardType: TextInputType.emailAddress,
                      validator: AppValidators.email,
                    ),
                    betweenSection(),
                    GlobalTextField(
                      controller: controller.password,
                      labelText: "Create Password",
                      hintText: "Enter your password here",
                      keyboardType: TextInputType.visiblePassword,
                      isHidden: true,
                      validator: AppValidators.password,
                    ),

                    verticalSpacing(40),
                    // Continue button
                    Obx(
                      () => GlobalAppButton(
                        text: "Continue",
                        onTap: () => controller.signUp(),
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

            // verticalSpacing(200),
            SizedBox(
              height: Get.height * .12,
            ),
            // Already have an account? Sign In
            CustomRichText(
              firstText: "Already have an account? ",
              secondText: "Sign In",
              onTap: () => controller.navigateToLogin(),
            ),
            verticalSpacing(20),
          ],
        ),
      ),
    );
  }
}
