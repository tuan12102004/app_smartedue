import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Grabber extends StatelessWidget {
  const Grabber({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36.w,
      height: 5.h,
      decoration: BoxDecoration(
        color: ElementColors.elementDefaultSecondary,
        borderRadius: BorderRadius.circular(2.5.r),
      ),
    );
  }
}
