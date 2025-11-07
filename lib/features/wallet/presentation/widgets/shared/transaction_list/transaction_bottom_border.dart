import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionBottomBorder extends StatelessWidget {
  const TransactionBottomBorder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 0.3.w,
            color: BorderColors.borderDefaultDefault,
          ),
        ),
      ),
    );
  }
}
