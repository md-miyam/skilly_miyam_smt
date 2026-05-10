import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skilly88/app/core/const/app_colors.dart';
import 'package:skilly88/app/core/global/custom_text.dart';
import 'package:skilly88/app/core/global/spacing.dart';
import '../controllers/on_boarding_controller.dart';
import 'onboarding_image_card.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingPage page;

  const OnboardingPageItem({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          const OnboardingImageCard(),
          verticalSpacing(32),

          // Title
          Center(
            child: headingText(
              context: context,
              text: page.title,
              textAlign: TextAlign.center,
              maxLines: 3,
            ),
          ),

          verticalSpacing(12),

          // Description
          Center(
            child: normalTextv2(
              context: context,
              text: page.description,
              color: AppColors.getBlackColor(context).withValues(alpha: 0.6),
              textAlign: TextAlign.center,
              maxLines: 4,
            ),
          ),
        ],
      ),
    );
  }
}
