import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global/app_btn.dart';
import '../../../core/global/custom_back_button.dart';
import '../../../core/global/custom_text.dart';
import '../../../core/global/spacing.dart';
import '../../../core/global/text_form_field.dart';
import '../../../core/service/image/app_network_image_v2.dart';
import '../../../core/validation/validators/app_validators.dart';
import '../controllers/forgot_pass_email_controller.dart';

class ForgotPassEmailView extends GetView<ForgotPassEmailController> {
  const ForgotPassEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      body: Stack(
        children: [
          SingleChildScrollView(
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
                  text: "Forgot Password",
                  textAlign: TextAlign.center,
                ),
                normalText(
                  context: context,
                  text: "Enter email address to receive code",
                  textAlign: TextAlign.center,
                  color: AppColors.getBlackColor(
                    context,
                  ).withValues(alpha: 0.6),
                ),

                verticalSpacing(40),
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
                        verticalSpacing(40),
                        // Login button
                        Obx(
                          () => GlobalAppButton(
                            text: "Send Code",
                            onTap: () => controller.sendCode(),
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
          // CustomBackButton
          Positioned(left: 16.w, top: 40.h, child: const CustomBackButton()),
        ],
      ),
    );
  }
}
