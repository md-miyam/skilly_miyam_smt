import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/const/icons_path.dart';
import '../../home/views/home_view.dart';
import '../../professional/views/professional_view.dart';
import '../../profile/views/profile_view.dart';
import '../controllers/bottom_nev_controller.dart';

class BottomNevView extends GetView<BottomNevController> {
  const BottomNevView({super.key});

  final pages = const [
    HomeView(),
    Center(child: Text("Shifts")),
    Center(child: Text("Add")),
    ProfessionalView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        extendBody: true,
        body: pages[controller.currentIndex.value],

        // Floating center button style bottom bar
        floatingActionButton: FloatingActionButton(
          onPressed: () => controller.changeTab(2),
          backgroundColor: AppColors.getBlackColor(context),
          shape: const CircleBorder(),
          elevation: 4,
          child: Icon(
            Icons.add,
            color: AppColors.getWhiteColor(context),
            size: 30.sp,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

        bottomNavigationBar: BottomAppBar(
          padding: EdgeInsets.zero,
          color: AppColors.getCardColor(context),
          shape: const CircularNotchedRectangle(),
          notchMargin: 8,
          child: SizedBox(
            height: 60.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _item(context, IconsPath.home, "Home", 0),
                _item(context, IconsPath.shift, "Shifts", 1),

                const SizedBox(width: 40), // space for FAB

                _item(context, IconsPath.rank, "Professional", 3),
                _item(context, IconsPath.profile, "Profile", 4),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _item(BuildContext context, String assetPath, String label, int index) {
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      behavior: HitTestBehavior.opaque,
      child: Obx(() {
        final isActive = controller.currentIndex.value == index;
        final color = isActive 
            ? AppColors.getBlackColor(context) 
            : AppColors.getInactiveColor(context);

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              assetPath,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              height: 24.h,
              width: 24.w,
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                color: color,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        );
      }),
    );
  }
}
