import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8.w,
      children: [
        Expanded(
          child: Divider(
            color: Color(0xFF000000).withValues(alpha: 0.2),
            thickness: 1.h,
          ),
        ),
        Text(
          "Hoặc",
          style: Theme.of(context).textTheme.labelMedium!.copyWith(
            color: Color(0xFF000000).withValues(alpha: 0.2),
            fontWeight: FontWeight.w400,
          ),
        ),
        Expanded(
          child: Divider(
            color: Color(0xFF000000).withValues(alpha: 0.2),
            thickness: 1.h,
          ),
        ),
      ],
    );
  }
}
