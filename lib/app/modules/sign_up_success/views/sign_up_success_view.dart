import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:skilly88/app/core/const/image_path.dart';
import 'package:skilly88/app/core/global/custom_text.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global/app_btn.dart';
import '../../../core/global/spacing.dart';
import '../../../core/service/image/app_network_image_v2.dart';
import '../controllers/sign_up_success_controller.dart';

class SignUpSuccessView extends GetView<SignUpSuccessController> {
  const SignUpSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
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

                if (Theme.of(context).brightness == Brightness.dark)
                  ResponsiveImage.svg(
                    svgSource: ImagePath.signupSuccess,
                    width: 200.w,
                    height: 200.h,
                    fit: BoxFit.contain,
                  )
                else
                  ResponsiveImage.asset(
                    assetPath: ImagePath.signupSuccessBlack,
                    width: 200.w,
                    height: 200.h,
                    fit: BoxFit.contain,
                  ),

                verticalSpacing(12),

                headingText(context: context, text: "Congratulations 🎉"),
                normalText(
                  context: context,
                  text: "You account has been successfully\ncreated!",
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            verticalSpacing(150),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: GlobalAppButton(
                text: "Go to Log In",
                onTap: controller.navigateToLogin,
                isEnabled: true,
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
    );
  }
}
