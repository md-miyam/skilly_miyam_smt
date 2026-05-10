import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skilly88/app/core/global/app_btn.dart';
import 'package:skilly88/app/core/global/custom_text.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global/spacing.dart';
import '../../../core/service/image/app_network_image_v2.dart';
import '../controllers/role_selection_controller.dart';
import '../widgets/role_container.dart';

class RoleSelectionView extends GetView<RoleSelectionController> {
  const RoleSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      body: Column(
        children: [
          verticalSpacing(80),
          // Logo
          Center(
            child: ResponsiveImage.svg(
              svgSource: IconsPath.logo,
              svgColor: AppColors.getBlackColor(context),
              height: 60.h,
            ),
          ),
          verticalSpacing(12),
          headingText(
            context: context,
            text: "Choose how you want to\ncontinue",
            color: AppColors.getBlackColor(context),
            maxLines: 2,
            textAlign: TextAlign.center,
          ),
          verticalSpacing(24),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Obx(
              () => Column(
                children: [
                  RoleContainer(
                    onTap: () => controller.selectRole(UserRole.business),
                    isSelected:
                        controller.selectedRole.value == UserRole.business,
                    title: "For Business",
                    subTitle:
                        "Post shifts and hire skilled professionals for your hospitality needs",
                  ),
                  betweenSection(),
                  RoleContainer(
                    onTap: () => controller.selectRole(UserRole.professional),
                    isSelected:
                        controller.selectedRole.value == UserRole.professional,
                    title: "For Professional",
                    subTitle:
                        "Find flexible shifts and grow your career in hospitality",
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Obx(
              () => GlobalAppButton(
                text: "Continue",
                onTap: () => controller.navigateToSignUp(),
                isEnabled: controller.isRoleSelected,
                backgroundColor: AppColors.getBlackColor(context),
                disabledColor: AppColors.inactiveColor,
                textColor: AppColors.getWhiteColor(context),
                borderRadius: 30,
                height: 48.h,
              ),
            ),
          ),
          verticalSpacing(20),
        ],
      ),
    );
  }
}
