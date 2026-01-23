import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/consts/app_colors.dart';

class TitleAndContentCus extends StatelessWidget {
  final String title;
  final Widget input;
  final double? fontSizeTitle;
  final Color? colorTitle;
  final bool isRequired;

  const TitleAndContentCus({
    super.key,
    required this.title,
    required this.input,
    this.fontSizeTitle,
    this.colorTitle,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4.h,
      children: [
        Row(
          spacing: 2.w,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontSize: fontSizeTitle ?? 15.sp,
                color: colorTitle ?? TextColors.textDefaultPrimary,
                fontWeight: FontWeight.w400,
              ),
            ),
            if (isRequired)
              Text(
                "*",
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: fontSizeTitle ?? 15.sp,
                  color: Colors.red,
                  fontWeight: FontWeight.w400,
                ),
              ),
          ],
        ),
        input,
        SizedBox(height: 16.h),
      ],
    );
  }
}
