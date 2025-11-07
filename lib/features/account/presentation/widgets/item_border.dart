import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemBorder extends StatelessWidget {
  const ItemBorder({super.key, required this.onPressed, required this.child, this.padding});
  final void Function() onPressed;
  final Widget child;
  final double? padding;

  @override
  Widget build(BuildContext context) {
    return CustomAdaptiveTapEffect(
      onPressed: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(
            color: BorderColors.borderDefaultDefault,
            width: 1.h,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(padding ?? 16.w),
          child: child,
        ),
      ),
    );
  }
}
