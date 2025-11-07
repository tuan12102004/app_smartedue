import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionSmallLabel extends StatelessWidget {
  final String label;

  const TransactionSmallLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextTheme.of(context).displaySmall!.copyWith(
        color: TextColors.textDefaultSecondary,
        fontSize: 13.sp,
        fontWeight: FontWeight.w400,
        height: (18 / 13).sp,
        letterSpacing: -0.08.sp,
      ),
    );
  }
}
