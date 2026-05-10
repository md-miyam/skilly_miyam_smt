import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../const/app_colors.dart';

// class CustomBackButton extends StatelessWidget {
//   final void Function()? onTap;
//
//   const CustomBackButton({super.key, this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap ?? () => Get.back(),
//       child: Container(
//         width: 34.w,
//         height: 44.w,
//         decoration: BoxDecoration(
//           color: AppColors.getInputFillColor(context),
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.getShadowColor(context),
//               blurRadius: 0.7,
//               offset: const Offset(0, 0),
//             ),
//           ],
//         ),
//         child: Icon(
//           Icons.arrow_back,
//           size: 20.sp,
//           color: AppColors.getBlackColor(context),
//         ),
//       ),
//     );
//   }
// }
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
        child: Container(
          width: 40.w,
          height: 40.w,
          alignment: Alignment.center,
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