import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/global/app_btn.dart';
import '../../../core/global/custom_text.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      appBar: AppBar(
        title: normalText(context: context, text: "HomeView"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Obx(
            () => GlobalAppButton(
              text: "Logout",
              onTap: () => controller.logout(),
              isEnabled: !controller.isLoggingOut.value,
              isLoading: controller.isLoggingOut.value,
              backgroundColor: AppColors.getBlackColor(context),
              textColor: AppColors.getWhiteColor(context),
              borderRadius: 30,
            ),
          ),
        ),
      ),
    );
  }
}
