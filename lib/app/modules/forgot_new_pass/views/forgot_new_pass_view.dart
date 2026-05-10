import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global/app_btn.dart';
import '../../../core/global/custom_text.dart';
import '../../../core/global/spacing.dart';
import '../../../core/global/text_form_field.dart';
import '../../../core/service/image/app_network_image_v2.dart';
import '../../../core/validation/validators/app_validators.dart';
import '../controllers/forgot_new_pass_controller.dart';

class ForgotNewPassView extends GetView<ForgotNewPassController> {
  const ForgotNewPassView({super.key});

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

            verticalSpacing(40),

            headingText(
              context: context,
              text: "Set New Password",
              textAlign: TextAlign.center,
            ),
            normalText(
              context: context,
              text: "Create unique password",
              textAlign: TextAlign.center,
              color: AppColors.getBlackColor(context).withValues(alpha: 0.6),
            ),

            verticalSpacing(40),
            // Form
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    betweenSection(),
                    GlobalTextField(
                      controller: controller.newPassword,
                      labelText: "New Password",
                      hintText: "Enter your password here",
                      keyboardType: TextInputType.visiblePassword,
                      isHidden: true,
                      validator: AppValidators.password,
                      autovalidateMode: AutovalidateMode.disabled,
                    ),
                    betweenSection(),
                    GlobalTextField(
                      controller: controller.confirmPassword,
                      labelText: "Confirm Password",
                      hintText: "Enter your password here",
                      keyboardType: TextInputType.visiblePassword,
                      isHidden: true,
                      validator: (value) => AppValidators.confirmPassword(
                        value,
                        controller.newPassword.text.trim(),
                      ),
                      autovalidateMode: AutovalidateMode.disabled,
                    ),
                    verticalSpacing(40),
                    // Login button
                    Obx(
                      () => GlobalAppButton(
                        text: "Done",
                        onTap: () => controller.changePassword(),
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
          ],
        ),
      ),
    );
  }
}
