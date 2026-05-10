import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skilly88/app/core/const/app_colors.dart';
import 'package:skilly88/app/core/global/app_btn.dart';
import '../controllers/on_boarding_controller.dart';

class OnboardingActionButton extends GetView<OnBoardingController> {
  const OnboardingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: GlobalAppButton(
          text: controller.pages[controller.currentPage.value].buttonText,
          onTap: () {
            controller.nextPage();
          },
          backgroundColor: AppColors.getBlackColor(context),
          textColor: AppColors.getWhiteColor(context),
          borderRadius: 30,
          height: 48.h,
        ),
      ),
    );
  }
}
