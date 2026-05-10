import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skilly88/app/core/const/image_path.dart';
import 'package:skilly88/app/core/service/image/app_network_image_v2.dart';

class OnboardingImageCard extends StatelessWidget {
  const OnboardingImageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateY(0.1),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 20.r,
              offset: Offset(5.w, 10.h),
            ),
          ],
        ),
        child: ResponsiveImage.svg(
          svgSource: Theme.of(context).brightness == Brightness.dark
              ? ImagePath.onBoardingBlack
              : ImagePath.onBoarding,
          width: 320.w,
          height: 320.h,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
