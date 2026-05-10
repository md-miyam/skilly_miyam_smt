import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilly88/app/core/const/app_colors.dart';
import 'package:skilly88/app/core/global/spacing.dart';

import '../controllers/on_boarding_controller.dart';
import '../widgets/onboarding_action_button.dart';
import '../widgets/onboarding_logo.dart';
import '../widgets/onboarding_page_view.dart';
import '../widgets/onboarding_progress_indicator.dart';

class OnBoardingView extends GetView<OnBoardingController> {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          verticalSpacing(40),
          
          // Logo Section
          const OnboardingLogo(),
          
          verticalSpacing(20),
          
          // Progress Section
          const OnboardingProgressIndicator(),
          
          verticalSpacing(12),
          
          // Content Section
          const OnboardingPageView(),
          
          // Action Section
          const OnboardingActionButton(),
          
          verticalSpacing(20),
        ],
      ),
    );
  }
}
