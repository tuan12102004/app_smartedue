import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class TransactionDayHeader extends StatelessWidget {
  final DateTime date;

  const TransactionDayHeader({super.key, required this.date});

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    return today == target;
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _isToday(date) ? 'Hôm nay' : DateFormat('dd/MM/yyyy').format(date),
      style: TextTheme.of(context).displaySmall!.copyWith(
        color: TextColors.textDefaultTertiary,
        fontSize: 13.sp,
        fontWeight: FontWeight.w600,
        height: (18 / 13).sp,
        letterSpacing: -0.08.sp,
      ),
    );
  }
}
