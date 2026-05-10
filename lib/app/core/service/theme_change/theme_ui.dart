import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../const/app_colors.dart';
import 'theme_controller.dart';

class ThemeUi extends StatelessWidget {
  ThemeUi({super.key});

  final ThemeController controller = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildOption(
            context: context,
            icon: Icons.light_mode_rounded,
            label: 'Light',
            value: 'light',
          ),
          SizedBox(width: 8.w),
          _buildOption(
            context: context,
            icon: Icons.dark_mode_rounded,
            label: 'Dark',
            value: 'dark',
          ),
          SizedBox(width: 8.w),
          _buildOption(
            context: context,
            icon: Icons.settings_suggest_rounded,
            label: 'System',
            value: 'system',
          ),
        ],
      ),
    );
  }

  Widget _buildOption({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
  }) {
    final bool isSelected = controller.themeMode.value == value;

    return GestureDetector(
      onTap: () => controller.setThemeMode(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor.withValues(alpha: 0.15)
              : AppColors.getInputFillColor(context),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22.sp,
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.getInactiveColor(context),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 11.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected
                    ? AppColors.primaryColor
                    : AppColors.getBlackColor(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

