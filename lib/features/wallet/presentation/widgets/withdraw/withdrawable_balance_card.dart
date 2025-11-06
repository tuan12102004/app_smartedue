import 'package:app_smartedu_3220/common/extensions/double_extension.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WithdrawableBalanceCard extends StatelessWidget {
  final double balance;

  const WithdrawableBalanceCard({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
          width: 0.5.w,
          color: BorderColors.borderDefaultDefault,
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Số dư có thể rút',
              style: TextTheme.of(context).labelSmall!.copyWith(
                color: TextColors.textDefaultSecondary,
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
                height: (18 / 13).sp,
                letterSpacing: -0.08.sp,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              '${balance.toThousand()} VND',
              style: TextTheme.of(context).labelSmall!.copyWith(
                color: TextColors.textDefaultPrimary,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                height: (25 / 20).sp,
                letterSpacing: -0.45.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
