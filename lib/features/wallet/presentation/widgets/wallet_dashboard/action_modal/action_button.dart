import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const ActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(top: 10.h, bottom: 10.h),
        child: Row(
          children: [
            Icon(icon, size: 26.sp, color: IconColors.iconBrandPrimary),

            SizedBox(width: 16.w),

            Text(
              label,
              style: TextTheme.of(context).displaySmall!.copyWith(
                color: TextColors.textDefaultPrimary,
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                height: (20 / 15).sp,
                letterSpacing: -0.45.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
