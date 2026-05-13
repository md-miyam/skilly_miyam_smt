import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../const/app_colors.dart';

class CustomBackButton extends StatelessWidget {
  final void Function()? onTap;

  const CustomBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap ?? () => Get.back(),
        borderRadius: BorderRadius.circular(999),
        child: Ink(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: AppColors.getInputFillColor(context),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.getShadowColor(context),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Icon(
            Icons.arrow_back,
            size: 18.sp,
            color: AppColors.getBlackColor(context),
          ),
        ),
      ),
    );
  }
}



// CustomBackButton
// Positioned(
// left: 16.w,
// top: 40.h,
// child: CustomBackButton(),
// ),