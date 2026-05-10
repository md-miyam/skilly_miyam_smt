import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../const/app_colors.dart';
import '../../global/custom_text.dart';
import '../../global/spacing.dart';
import 'theme_ui.dart';

class ThemeSelectionScreen extends StatelessWidget {
  const ThemeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back Button
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: AppColors.getCardColor(context),
                        borderRadius: BorderRadius.circular(100.r),
                        border: Border.all(
                          color: AppColors.shadowColor,
                          width: 1,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.arrow_back,
                        color: AppColors.getBlackColor(context),
                        size: 20.sp,
                      ),
                    ),
                  ),
                  betweenSection(),
                  // Title
                  headingText(
                    context: context,
                    text: 'Change Theme',
                    fontWeight: FontWeight.bold,
                  ),
                  betweenSection(),
                  // Description
                  normalText(
                    context: context,
                    text: 'Select your preferred theme',
                    color: AppColors.getBlackColor(
                      context,
                    ).withValues(alpha: 0.6),
                  ),
                ],
              ),
            ),
            // Theme Options
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [ThemeUi()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
