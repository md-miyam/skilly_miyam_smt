import 'package:flutter/material.dart';
import 'package:skilly88/app/core/global/custom_text.dart';

class CustomRichText extends StatelessWidget {
  final String firstText;
  final String secondText;
  final Color? firstTextColor;
  final Color? secondTextColor;
  final void Function()? onTap;
  final int? firstFlex;
  final int? secondFlex;
  final TextStyle? firstTextStyle;
  final TextStyle? secondTextStyle;

  const CustomRichText({
    super.key,
    required this.firstText,
    required this.secondText,
    this.firstTextColor,
    this.secondTextColor,
    this.onTap,
    this.firstFlex,
    this.secondFlex,
    this.firstTextStyle,
    this.secondTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          flex: firstFlex ?? 2,
          child: mediumText(text: firstText, fontWeight: FontWeight.w400),
        ),
        Flexible(
          flex: secondFlex ?? 1,
          child: InkWell(
            onTap: onTap,
            child: mediumText(text: secondText, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

// Text(
// firstText,
// style:
// firstTextStyle ??
// AppTextStyles.medium13.copyWith(
// color: firstTextColor ?? AppColors.secondaryTextColor,
// ),
// overflow: TextOverflow.ellipsis,
// maxLines: 1,
// ),

// TextButton(
// onPressed: onTap,
// // child: Text(
// //   secondText,
// //   style: AppTextStyles.medium13.copyWith(
// //     color: secondTextColor ?? AppColors.primaryColor,
// //     decoration: TextDecoration.underline,
// //     decorationColor: AppColors.getBlackColor(context),
// //     decorationThickness: 2,
// //     decorationStyle: TextDecorationStyle.solid,
// //   ),
// //   maxLines: 1,
// //   overflow: TextOverflow.ellipsis,
// // ),
// smallText()
// ),
