import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../const/app_colors.dart';

Widget headingText({
  required BuildContext context,
  required String text,
  FontWeight fontWeight = FontWeight.bold,
  Color? color,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  TextOverflow overflow = TextOverflow.ellipsis,
}) {
  return MediaQuery(
    data: MediaQuery.of(context).copyWith(
      textScaler: const TextScaler.linear(1.0),
    ),
    child: Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.spaceGrotesk(
        color: color ?? AppColors.getBlackColor(context),
        fontSize: 22.sp,
        fontWeight: fontWeight,
      ),
    ),
  );
}
Widget headingTextV2({
  required BuildContext context,
  required String text,
  FontWeight fontWeight = FontWeight.bold,
  Color? color,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  TextOverflow overflow = TextOverflow.ellipsis,
}) {
  return Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: GoogleFonts.spaceGrotesk(
          color: color ?? AppColors.getBlackColor(context),
          fontSize: 18.sp,
          fontWeight: fontWeight,
        ),
      ),
    ),
  );
}

Widget normalText({
  required BuildContext context,
  required String text,
  FontWeight fontWeight = FontWeight.normal,
  Color? color,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  TextOverflow overflow = TextOverflow.ellipsis,
}) {
  return Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: GoogleFonts.spaceGrotesk(
          color: color ?? AppColors.getBlackColor(context),
          fontSize: 16.sp,
          fontWeight: fontWeight,
        ),
      ),
    ),
  );
}

Widget normalTextv2({
  required BuildContext context,
  required String text,
  FontWeight fontWeight = FontWeight.normal,
  Color? color,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  TextOverflow overflow = TextOverflow.ellipsis,
}) {
  return Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: GoogleFonts.spaceGrotesk(
          color: color ?? AppColors.getBlackColor(context),
          fontSize: 13.sp,
          fontWeight: fontWeight,
        ),
      ),
    ),
  );
}

Widget mediumText({
  required String text,
  FontWeight fontWeight = FontWeight.w500,
  Color? color,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  TextOverflow overflow = TextOverflow.ellipsis,
  double? fontSize,
}) {
  return Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: GoogleFonts.spaceGrotesk(
          color: color ?? AppColors.getBlackColor(context),
          fontSize: fontSize ?? 14.sp,
          fontWeight: fontWeight,
        ),
      ),
    ),
  );
}

Widget smallText({
  required BuildContext context,
  required String text,
  
  FontWeight fontWeight = FontWeight.w400,
  Color? color,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  TextOverflow overflow = TextOverflow.ellipsis,
  double? fontSize,
}) {
  return Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: GoogleFonts.spaceGrotesk(
          color: color ?? AppColors.getBlackColor(context),
          fontSize: fontSize ?? 12.sp,
          fontWeight: fontWeight,
        ),
      ),
    ),
  );
}



Widget smallerText({
  required BuildContext context,
  required String text,
  FontWeight fontWeight = FontWeight.w500,
  Color? color,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  TextOverflow overflow = TextOverflow.ellipsis,
}) {
  return Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: GoogleFonts.spaceGrotesk(
          color: color ?? AppColors.getBlackColor(context),
          fontSize: 10.sp,
          fontWeight: fontWeight,
        ),
      ),
    ),
  );
}

/*
sample usage.

headingText(text: "Heading"),
normalText(text: "Body text here"),
smallText(text: "Footnote or label"),

*/
