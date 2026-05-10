import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skilly88/app/core/global/custom_text.dart';
import '../../../core/const/app_colors.dart';

class RoleContainer extends StatelessWidget {
  final void Function()? onTap;
  final String title;
  final String subTitle;
  final bool isSelected;

  const RoleContainer({
    super.key,
    this.onTap,
    required this.title,
    required this.subTitle,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.getBlackColor(context),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected
                ? AppColors.roleContainerBorderColor
                : const Color(0xFF424443),
            width: 2,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              headingText(
                context: context,
                text: title,
                color: AppColors.getLightGrayColor(context),
              ),
              mediumText(
                text: subTitle,
                color: AppColors.getLightGrayColor(context),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
