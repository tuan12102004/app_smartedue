import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionHeader extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const SectionHeader({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextTheme.of(context).displaySmall!.copyWith(
              color: TextColors.textDefaultSecondary,
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              height: (20 / 15).sp,
              letterSpacing: -0.23.sp,
            ),
          ),
        ),

        InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            child: Text(
              'Xem tất cả',
              style: TextTheme.of(context).displaySmall!.copyWith(
                color: TextColors.textButtonPlain,
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                height: (20 / 15).sp,
                letterSpacing: -0.23.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
