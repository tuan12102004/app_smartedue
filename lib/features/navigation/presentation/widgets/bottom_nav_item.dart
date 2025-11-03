import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.primaryColor,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? primaryColor;

  @override
  Widget build(BuildContext context) {
    return CustomAdaptiveTapEffect(
      onPressed: onTap,
      child: Column(
        spacing: 4.h,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon
          Icon(
            icon,
            color: primaryColor ?? IconColors.iconTabBarUnselected,
            size: 24.sp,
          ),
      
          // Label
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall!.copyWith(
              color: primaryColor ?? IconColors.iconTabBarUnselected,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
