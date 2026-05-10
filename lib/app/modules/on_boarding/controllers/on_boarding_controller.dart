import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilly88/app/routes/app_pages.dart';

class OnboardingPage {
  final String image;
  final String title;
  final String description;
  final String buttonText;

  OnboardingPage({
    required this.image,
    required this.title,
    required this.description,
    required this.buttonText,
  });
}

class OnBoardingController extends GetxController {
  late PageController pageController;
  final RxInt currentPage = 0.obs;

  final List<OnboardingPage> pages = [
    OnboardingPage(
      image: 'assets/images/onboarding_1.png',
      title: 'Welcome to MapleStaff',
      description:
          'Connecting Canadas finest hospitality\ntalent with top tier businesses',
      buttonText: 'Next',
    ),
    OnboardingPage(
      image: 'assets/images/onboarding_2.png',
      title: 'Work on Your Own Terms',
      description:
          'Pick shifts that fit your schedule, earn\ninstantly, and claim your spot at the top',
      buttonText: 'Next',
    ),
    OnboardingPage(
      image: 'assets/images/onboarding_3.png',
      title: 'Staffing Solved in Minutes',
      description:
          'Post shifts, review verified pros, and manage\nyour workforce with ease.',
      buttonText: 'Get Started',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
    pageController.addListener(() {
      currentPage.value = pageController.page?.round() ?? 0;
    });
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void nextPage() {
    if (currentPage.value < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to login screen
      Get.offAllNamed(Routes.LOGIN);
    }
  }

  void previousPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  bool get isLastPage => currentPage.value == pages.length - 1;
  bool get isFirstPage => currentPage.value == 0;
}
