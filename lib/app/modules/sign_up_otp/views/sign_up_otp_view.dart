import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skilly88/app/core/const/icons_path.dart';
import 'package:skilly88/app/core/global/app_btn.dart';
import 'package:skilly88/app/core/global/custom_text.dart';
import 'package:skilly88/app/core/service/image/app_network_image_v2.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/global/custom_rich_text.dart';
import '../../../core/global/spacing.dart';
import '../../../core/validation/validators/app_validators.dart';
import '../controllers/sign_up_otp_controller.dart';
import '../widget/otp_pin_put_widget.dart';

class SignUpOtpView extends GetView<SignUpOtpController> {
  const SignUpOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: controller.formKey,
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

                verticalSpacing(40),

                headingText(
                  context: context,
                  text: "Verification code",
                  textAlign: TextAlign.center,
                ),
                normalText(
                  context: context,
                  text: "Apply verification code",
                  textAlign: TextAlign.center,
                  color: AppColors.getBlackColor(
                    context,
                  ).withValues(alpha: 0.6),
                ),

                verticalSpacing(40),

                OtpPinPutWidget(
                  controller: controller.otpController,
                  onCompleted: null,
                  validator: AppValidators.otp,
                ),

                verticalSpacing(40),

                Obx(
                  () => CustomRichText(
                    firstText: "Didn't receive the code? ",
                    secondText: controller.canResend.value
                        ? "Resend"
                        : "Resend in ${controller.secondsRemaining.value}s",
                    onTap: () => controller.resendOtp(),
                  ),
                ),
                verticalSpacing(24),
                Obx(
                  () => GlobalAppButton(
                    text: "Continue",
                    onTap: () => controller.verifyOtp(),
                    isEnabled: !controller.isVerifying.value,
                    isLoading: controller.isVerifying.value,
                    backgroundColor: AppColors.getBlackColor(context),
                    textColor: AppColors.getWhiteColor(context),
                    borderRadius: 30,
                    height: 48.h,
                  ),
                ),

                verticalSpacing(20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
