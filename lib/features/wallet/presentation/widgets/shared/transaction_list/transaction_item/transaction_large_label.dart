import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionLargeLabel extends StatelessWidget {
  final String label;
  final Color color;
  final FontWeight fontWeight;

  const TransactionLargeLabel({
    super.key,
    required this.label,
    required this.color,
    required this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextTheme.of(context).displaySmall!.copyWith(
        color: color,
        fontSize: 16.sp,
        fontWeight: fontWeight,
        height: (21 / 16).sp,
        letterSpacing: -0.31.sp,
      ),
    );
  }
}
