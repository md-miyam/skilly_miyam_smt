import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skilly88/app/core/const/app_colors.dart';
import '../controllers/on_boarding_controller.dart';

class OnboardingProgressIndicator extends GetView<OnBoardingController> {
  const OnboardingProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          children: List.generate(
            controller.pages.length,
            (index) => Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOutCubic,
                height: 2.h,
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  color: index <= controller.currentPage.value
                      ? AppColors.getBlackColor(context)
                      : AppColors.getBlackColor(context).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
