import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';
import 'package:hotel_booking/core/utils/constants/styles.dart';

class HomeTabBar extends StatelessWidget {
  final TabController tabController;

  const HomeTabBar({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryBlue10,
        borderRadius: BorderRadius.circular(24),
      ),
      child: TabBar(
        padding: EdgeInsets.all(4),
        dividerHeight: 0,
        controller: tabController,
        indicator: BoxDecoration(
          color: AppColors.primaryBlue,
          borderRadius: BorderRadius.circular(24),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelStyle: Styles.style14Medium,
        labelColor: AppColors.white,
        unselectedLabelColor: AppColors.slate500,
        tabs: const [
          Tab(text: "Offers"),
          Tab(text: "Guest Reviews"),
        ],
      ),
    );
  }
}
