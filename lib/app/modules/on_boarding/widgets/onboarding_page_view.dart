import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/on_boarding_controller.dart';
import 'onboarding_page_item.dart';

class OnboardingPageView extends GetView<OnBoardingController> {
  const OnboardingPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500.h,
      child: PageView.builder(
        controller: controller.pageController,
        onPageChanged: (index) {
          controller.currentPage.value = index;
        },
        itemCount: controller.pages.length,
        itemBuilder: (context, index) {
          final page = controller.pages[index];
          return OnboardingPageItem(page: page);
        },
      ),
    );
  }
}
