import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/bottom_nav_tab.dart';
import 'bottom_nav_item.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({
    super.key,
    required this.tabs,
    required this.onTabSelected,
    this.currentTabIndex = 0,
  });
  final List<BottomNavTab> tabs;
  final void Function(int index) onTabSelected;
  final int currentTabIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: BackgroundColors.backgroundDefaultPrimary,
        border: Border(
          top: BorderSide(
            width: 0.3.h,
            color: BorderColors.borderSeparatorNonOpaque,
          ),
        ),
      ),
      child: SafeArea(
        minimum: EdgeInsets.symmetric(vertical: 7.h, horizontal: 19.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            tabs.length,
            (i) => BottomNavItem(
              icon: tabs[i].icon,
              label: tabs[i].title,
              onTap: () => onTabSelected(i),
              primaryColor: _getPrimaryColor(i),
            ),
          ),
        ),
      ),
    );
  }

  // Get color
  Color? _getPrimaryColor(int i) =>
      i == currentTabIndex ? IconColors.iconTabBarSelected : null;
}
