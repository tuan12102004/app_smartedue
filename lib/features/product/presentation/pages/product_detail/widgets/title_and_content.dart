import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TitleAndContent extends StatelessWidget {
  const TitleAndContent({
    super.key,
    required this.title,
    this.colorTitle,
    this.fontSizeTitle,
    required this.content,
  });
  final Widget content;
  final String title;
  final double? fontSizeTitle;
  final Color? colorTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            fontSize: fontSizeTitle ?? 15.sp,
            color: colorTitle ?? TextColors.textDefaultSecondary,
          ),
        ),
        content,
      ],
    );
  }
}
