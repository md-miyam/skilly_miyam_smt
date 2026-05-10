import 'package:flutter/material.dart';

class AppColors {
  // ── Brand colors (same in both themes) ──────────────────────────
  static const Color primaryColor = Color(0xffFF4000);
  static const Color buttonColors = Color(0xffFF4000);
  static const Color enabledButtonColor = Color(0xFFFF9E7D);
  static const Color disabledButtonColor = Color(0xFFB0ADA9);
  static const Color roleContainerBorderColor = Color(0xFF00F1CD);

  static const LinearGradient gradientColor = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF7B4BF5), Color(0xFFBD5FF3)],
  );

  // ── Static constants (light-mode defaults, used when context is unavailable) ──
  static const Color lightGrayColor = Color(0xffF3F4F6);
  static const Color whiteColor = Colors.white;
  static const Color blackColor = Color(0xff000710);
  static final Color textBlackColor = const Color(0xff000710).withValues(alpha: 0.7);
  static final Color shadowColor = const Color(0xff000710).withValues(alpha: 0.1);
  static const Color inactiveColor = Color.fromARGB(255, 122, 122, 122);
  static const Color secondaryColor = Color(0xff000710);
  static final Color hintTextColor = const Color(0xFF1E1E2457);

  // ── Theme-aware getters (require BuildContext) ──────────────────

  // static bool _isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

  static bool _isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static Color getScaffoldColor(BuildContext context) => Theme.of(context).scaffoldBackgroundColor;


  //backgroundColor
  static Color getLightGrayColor(BuildContext context) => _isDark(context) ? const Color.fromARGB(255, 0, 0, 0) : const Color(0xffF3F4F6);
  //cardColor
  static Color getCardColor(BuildContext context) =>
      _isDark(context) ? const Color(0xff2C2C2C) : Colors.white;
  //cardColor 2
  static Color getCardLightColor(BuildContext context) => _isDark(context)
      ? const Color.fromARGB(255, 70, 70, 70)
      : const Color.fromARGB(255, 255, 255, 255);

  //card form Color
  static Color getCardFormColor(BuildContext context) =>
      _isDark(context) ? const Color.fromARGB(255, 70, 70, 70) : Color.fromARGB(255, 236, 236, 236);
        //card form Color
  static Color getCardFormPostColor(BuildContext context) =>
      _isDark(context) ? const Color(0xff2C2C2C) : Color.fromARGB(255, 236, 236, 236);
  
  static Color getBusinessProfileCardColor(BuildContext context) =>
      _isDark(context)
      ? const Color.fromARGB(255, 70, 70, 70)
      : Colors.transparent;
  // card in business profile
  static Color getBusinessProfileMainCardColor(BuildContext context) =>
      _isDark(context)
      ? const Color.fromARGB(255, 70, 70, 70)
      : const Color(0xFFE6F0FF);
  //cardColor for applicant
  static Color getApplicantCardGreen(BuildContext context) => _isDark(context)
      ? const Color.fromARGB(255, 70, 70, 70)
      : Color(0xFFE8F9F5);
  static Color getApplicantCardBlue(BuildContext context) => _isDark(context)
      ? const Color.fromARGB(255, 70, 70, 70)
      : Color(0xFFE8F9F5);
  //Support date color
  static Color getSupportDateColor(BuildContext context) => _isDark(context)
      ? const Color.fromARGB(255, 70, 70, 70)
      : Colors.grey.shade200;
  //Tap color
  static Color getTapBarColor(BuildContext context) =>
      _isDark(context) ? const Color(0xff2C2C2C) : const Color(0xFFE5E5E5);

  //earned cardColor
  static Color getEarnedCardColor(BuildContext context) =>
      _isDark(context) ? const Color(0xff2C2C2C) : Colors.black;
  static Color getWhiteColor(BuildContext context) =>
      _isDark(context) ? const Color(0xff1E1E1E) : Colors.white;

  static Color getBlackColor(BuildContext context) =>
      _isDark(context) ? Colors.white : const Color(0xff000710);
  //for fav icon
  static Color getBlackFavIconColor(BuildContext context) =>
      _isDark(context) ? const Color(0xff000710) : Colors.white;
  //Skill color
  static Color getSkillColor(BuildContext context) =>
      _isDark(context) ? const Color(0xFF184D43) : const Color(0xFFC9DAD7);

  //Rank card color
  static Color getRankCardColor(BuildContext context) =>
      _isDark(context) ? const Color(0xFFAD8B00) : const Color(0xFFF4DC79);

  //role selection card color
  static Color getRoleCardColor(BuildContext context) => _isDark(context)
      ? const Color.fromARGB(255, 70, 70, 70)
      : const Color.fromARGB(255, 0, 0, 0);
  //card color in  rank details skills
  static Color getSkillsRankCardColor(BuildContext context) => _isDark(context)
      ? const Color.fromARGB(255, 70, 70, 70)
      : const Color(0xFFE8F8F5);
  //card color in  rank details skills
  static Color getSkillsRankCardBlueColor(BuildContext context) => _isDark(context)
      ? const Color.fromARGB(255, 52, 57, 59)
      : const Color(0xFFEFF6FF);

static Color getRankCardColorWhenDownTrend(BuildContext context) => _isDark(context)
    ? const Color(0xFFB8962E)
    : const Color(0xFFE6C75A);

  static Color getTextBlackColor(BuildContext context) => _isDark(context)
      ? Colors.white70
      : const Color(0xff000710).withValues(alpha: 0.7);

  static Color getSecondaryColor(BuildContext context) =>
      _isDark(context) ? Colors.white : const Color(0xff000710);

  static Color getShadowColor(BuildContext context) => _isDark(context)
      ? Colors.black.withValues(alpha: 0.3)
      : const Color(0xff000710).withValues(alpha: 0.1);

  static Color getInactiveColor(BuildContext context) =>
      _isDark(context) ? Colors.grey : const Color.fromARGB(255, 122, 122, 122);

  static Color getHintTextColor(BuildContext context) =>
      _isDark(context) ? Colors.white54 : const Color(0xff1e1e2457);

  static Color getDividerColor(BuildContext context) =>
      _isDark(context) ? Colors.white24 : Colors.grey.shade300;

  static Color getInputFillColor(BuildContext context) =>
      _isDark(context) ? const Color(0xff2C2C2C) : Color(0xFFF6F6F6);

      //Subscription card color
        //cardColor

}
