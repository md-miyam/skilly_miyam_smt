import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../const/app_colors.dart';
import '../service/image/app_network_image_v2.dart';
import 'custom_text.dart';
import 'loading.dart';

class GlobalAppButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isEnabled;
  final Color? backgroundColor;
  final Color? disabledColor;
  final Color textColor;
  final double borderRadius;
  final double? width;
  final double? height;
  final bool isLoading;
  final Widget? icon;
  final double iconSpacing;
  final Color? borderColor;
  final BuildContext? context;
  final String? imagePath;
  final double imageWidth;
  final double imageHeight;

  const GlobalAppButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isEnabled = true,
    this.backgroundColor,
    this.disabledColor,
    this.textColor = Colors.white,
    this.borderRadius = 100,
    this.width = double.infinity,
    this.height,
    this.isLoading = false,
    this.icon,
    this.iconSpacing = 6,
    this.borderColor,
    this.context,
    this.imagePath,
    this.imageWidth = 16,
    this.imageHeight = 16,
  });

  Color _resolvedBackground(BuildContext context) {
    if (borderColor != null) {
      // Outlined button - transparent/card background
      return AppColors.getCardColor(context);
    }
    return backgroundColor ?? AppColors.primaryColor;
  }

  Color _resolvedDisabledColor(BuildContext context) =>
      disabledColor ?? AppColors.getInputFillColor(context);

  Color _resolvedTextColor(BuildContext context) {
    if (borderColor != null) {
      // Outlined button - use black text in light mode, white in dark
      return AppColors.getBlackColor(context);
    }
    return textColor != Colors.white ? Colors.black : Colors.white;
  }

  Color _resolvedBorderColor(BuildContext context) =>
      borderColor ?? Colors.transparent;

  @override
  Widget build(BuildContext context) {
    final bool active = isEnabled && !isLoading;
    //final bool isDark = AppColors.shadowColor.opacity > 0.1;

    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          color: active
              ? _resolvedBackground(context)
              : _resolvedDisabledColor(context),
          borderRadius: BorderRadius.circular(borderRadius.r),
          border: borderColor != null
              ? Border.all(color: _resolvedBorderColor(context), width: 1.5)
              : null,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius.r),
          splashColor: borderColor != null
              ? AppColors.getShadowColor(context).withValues(alpha: 0.15)
              : Colors.white.withValues(alpha: 0.2),
          highlightColor: borderColor != null
              ? AppColors.getShadowColor(context).withValues(alpha: 0.1)
              : Colors.white.withValues(alpha: 0.1),
          onTap: active ? onTap : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: width,
            height: height ?? 52.h,
            alignment: Alignment.center,
            child: isLoading
                ? SizedBox(
                    width: 22.w,
                    height: 22.w,
                    // child: CircularProgressIndicator(
                    //   strokeWidth: 2.5,
                    //   valueColor: AlwaysStoppedAnimation<Color>(
                    //     _resolvedTextColor(context),
                    //   ),
                    // ),
                    child: btnLoading(),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (imagePath != null) ...[
                        ResponsiveImage.asset(
                          assetPath: imagePath!,
                          width: imageWidth.w,
                          height: imageHeight.h,
                          fit: BoxFit.contain,
                        ),
                        SizedBox(width: iconSpacing.w),
                      ],
                      if (icon != null) ...[
                        icon!,
                        SizedBox(width: iconSpacing.w),
                      ],
                      normalText(
                        text: text,
                        context: context,
                        color: _resolvedTextColor(context),
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}






// -----------------------------------------------------------------------------------------------------------------------------------------

// class GlobalAppButton extends StatelessWidget {
//   final String text;
//   final VoidCallback onTap;
//   final bool isEnabled;
//   final Color? backgroundColor;
//   final Color? disabledColor;
//   final Color textColor;
//   final double borderRadius;
//   final double? width;
//   final double? height;
//   final bool isLoading;

//   const GlobalAppButton({
//     super.key,
//     required this.text,
//     required this.onTap,
//     this.isEnabled = true,
//     this.backgroundColor,
//     this.disabledColor,
//     this.textColor = Colors.white,
//     this.borderRadius = 100,
//     this.width = double.infinity,
//     this.height,
//     this.isLoading = false,
//   });

//   Color get _resolvedBackground => backgroundColor ?? AppColors.buttonColors;

//   // Color get _resolvedDisabledColor =>
//   //     disabledColor ?? AppColors.disabledButtonColor;

//   Color get _resolvedDisabledColor =>
//       disabledColor ?? AppColors.blackColor;

//   @override
//   Widget build(BuildContext context) {
//     final bool active = isEnabled && !isLoading;

//     return Material(
//       color: Colors.transparent,
//       child: Ink(
//         decoration: BoxDecoration(
//           color: active ? _resolvedBackground : _resolvedDisabledColor,          borderRadius: BorderRadius.circular(borderRadius.r),
//         ),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(borderRadius.r),
//           splashColor: Colors.white.withValues(alpha: 0.3), // ripple color
//           highlightColor: Colors.white.withValues(alpha: 0.1),
//           onTap: active ? onTap : null,
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 200),
//             width: width,
//             height: height ?? 52.h,
//             alignment: Alignment.center,
//             child: isLoading
//                 ? SizedBox(
//                     width: 22.w,
//                     height: 22.w,
//                     child: CircularProgressIndicator(
//                       strokeWidth: 2.5,
//                       valueColor: AlwaysStoppedAnimation<Color>(textColor),
//                     ),
//                   )
//                 : normalText(
//                     text: text,
//                     color: textColor,
//                     fontWeight: FontWeight.w600,
//                   ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class BackButtonWidget extends StatelessWidget {
  final VoidCallback? onTap;

  const BackButtonWidget({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Get.back(),
      child: Builder(
        builder: (context) => Container(
          width: 32.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: AppColors.getInputFillColor(context),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.getShadowColor(context),
                blurRadius: 0.7,
                offset: const Offset(0, 0),
              ),
            ],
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
}

class BackButtonWidgetApp extends StatelessWidget {
  final VoidCallback? onTap;

  const BackButtonWidgetApp({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.back(),
      child: Builder(
        builder: (context) => Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            color: AppColors.getInputFillColor(context),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              Icons.arrow_back,
              size: 20.sp,
              color: AppColors.getBlackColor(context),
            ),
          ),
        ),
      ),
    );
  }
}

/*
// 1. Basic — matches your screenshot exactly
GlobalAppButton(
  text: 'Log In',
  onTap: () => // your login logic,
),

// 2. Disabled state (e.g. form not yet filled)
GlobalAppButton(
  text: 'Log In',
  onTap: () => // your login logic,
  isEnabled: false,
),

// 3. Loading state (e.g. awaiting API response)
GlobalAppButton(
  text: 'Log In',
  onTap: () => // your login logic,
  isLoading: _isLoading,
),

// 4. Custom color + text color
GlobalAppButton(
  text: 'Continue',
  onTap: () {},
  backgroundColor: Colors.black,
  textColor: Colors.white,
),

// 5. Compact / fixed width button
GlobalAppButton(
  text: 'Verify',
  onTap: () {},
  width: 160.w,
  height: 44.h,
),

// 6. Toggling enabled based on form state
GlobalAppButton(
  text: 'Sign Up',
  onTap: _handleSignUp,
  isEnabled: _formKey.currentState?.validate() ?? false,
),

*/
