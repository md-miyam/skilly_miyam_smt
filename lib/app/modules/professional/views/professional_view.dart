import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/const/app_colors.dart';
import '../controllers/professional_controller.dart';

class ProfessionalView extends GetView<ProfessionalController> {
  const ProfessionalView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.getLightGrayColor(context),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.getRankCardColorWhenDownTrend(context),
            leading: Icon(Icons.menu),
            title: Text("PROFESSIONAL"),
            expandedHeight: 120.h,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(color: AppColors.getSkillColor(context)),
              // title: Text("PROFESSIONAL"),
            ),
          ),

          // ---------------
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(20),
                child: Container(
                  height: 200.h,
                  color: AppColors.getRankCardColorWhenDownTrend(context),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 200.h,
                  color: AppColors.getRankCardColorWhenDownTrend(context),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 200.h,
                  color: AppColors.getRankCardColorWhenDownTrend(context),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 200.h,
                  color: AppColors.getRankCardColorWhenDownTrend(context),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 200.h,
                  color: AppColors.getRankCardColorWhenDownTrend(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
