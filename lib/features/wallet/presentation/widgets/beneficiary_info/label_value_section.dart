import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LabelValueSection extends StatelessWidget {
  final String label;
  final String value;

  const LabelValueSection({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextTheme.of(context).labelSmall!.copyWith(
            color: TextColors.textDefaultSecondary,
            fontSize: 15.sp,
            fontWeight: FontWeight.w400,
          ),
        ),

        SizedBox(height: 2.h),

        Text(
          value,
          style: TextTheme.of(context).labelSmall!.copyWith(
            color: TextColors.textDefaultPrimary,
            fontSize: 20.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
