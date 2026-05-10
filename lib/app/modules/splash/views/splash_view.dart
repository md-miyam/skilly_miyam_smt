import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:skilly88/app/core/global/loading_widget.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/global/custom_text.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    controller;
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      body: Center(
        child: Stack(
          children: [
            Center(
              child: headingText(
                context: context,
                text: 'Welcome to MapleStaff',
                fontWeight: FontWeight.bold,
                color: AppColors.getBlackColor(context),
              ),
            ),

            Positioned(
              bottom: 80.h,
              left: 0,
              right: 0,
              child: loading(value: 24),
            ),
          ],
        ),
      ),
    );
  }
}
