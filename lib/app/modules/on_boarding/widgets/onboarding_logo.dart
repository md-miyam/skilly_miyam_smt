import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skilly88/app/core/const/app_colors.dart';
import 'package:skilly88/app/core/const/icons_path.dart';
import 'package:skilly88/app/core/service/image/app_network_image_v2.dart';

class OnboardingLogo extends StatelessWidget {
  const OnboardingLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ResponsiveImage.svg(
        svgSource: IconsPath.logo,
        svgColor: AppColors.getBlackColor(context),
        height: 34.h,
        fit: BoxFit.contain,
      ),
    );
  }
}
