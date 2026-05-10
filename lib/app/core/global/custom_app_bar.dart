import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../const/app_colors.dart';
class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String? titleText;
  final Widget? leading;
  final List<Widget>? actions;
  final VoidCallback? onTap;

  const CustomAppBar({
    super.key,
    this.titleText,
    this.leading,
    this.actions,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      toolbarHeight: 56.h,

      leading: leading ?? _defaultLeading(context),

      title: titleText == null ? null : Text(titleText!),

      actions: actions,
    );
  }

  Widget _defaultLeading(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Get.back(),
      child: Center(
        child: Container(
          width: 36.w,
          height: 36.w,
          decoration: BoxDecoration(
            color: AppColors.getInputFillColor(context),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.arrow_back,
            size: 20.sp,
            color: AppColors.getBlackColor(context),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(56.h);
}