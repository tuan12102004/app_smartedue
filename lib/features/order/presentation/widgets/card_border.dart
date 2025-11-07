import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardBorder extends StatelessWidget {
  const CardBorder({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          width: 0.5.w,
          color: BorderColors.borderDefaultDefault,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(spacing: 12.h, children: children),
      ),
    );
  }
}
