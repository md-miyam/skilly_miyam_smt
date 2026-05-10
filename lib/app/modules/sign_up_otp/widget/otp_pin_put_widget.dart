import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import '../../../core/const/app_colors.dart';

class OtpPinPutWidget extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String)? onCompleted;
  final String? Function(String?)? validator;

  const OtpPinPutWidget({
    super.key,
    required this.controller,
    this.onCompleted,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 48.w,
      height: 48.h,
      textStyle: TextStyle(
        fontSize: 20.sp,
        color: AppColors.getBlackColor(context),
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: AppColors.getWhiteColor(context),
        border: Border.all(color: AppColors.getHintTextColor(context).withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(8.r),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.getBlackColor(context), width: 1.5),
      borderRadius: BorderRadius.circular(8.r),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        color: AppColors.getWhiteColor(context),
      ),
    );

    final errorPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: Colors.redAccent, width: 1.5),
      borderRadius: BorderRadius.circular(8.r),
    );

    return Pinput(
      length: 4,
      controller: controller,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: focusedPinTheme,
      submittedPinTheme: submittedPinTheme,
      errorPinTheme: errorPinTheme,
      errorTextStyle: TextStyle(color: Colors.redAccent, fontSize: 12.sp),
      showCursor: true,
      onCompleted: onCompleted,
      validator: validator,
      autofocus: true,
      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
      errorBuilder: (errorText, pin) {
        return Padding(
          padding: EdgeInsets.only(top: 8.h),
          child: Center(
            child: Text(
              errorText ?? "",
              style: TextStyle(color: Colors.redAccent, fontSize: 12.sp),
            ),
          ),
        );
      },
    );
  }
}
