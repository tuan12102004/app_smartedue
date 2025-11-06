import 'package:app_smartedu_3220/common/extensions/double_extension.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletBalanceInfo extends StatelessWidget {
  final double availableBalance;
  final double pendingCommission;

  const WalletBalanceInfo({
    super.key,
    required this.availableBalance,
    required this.pendingCommission,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              style: TextTheme.of(context).displaySmall!.copyWith(
                color: TextColors.textDefaultSecondary,
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
                height: (18 / 13).sp,
                letterSpacing: -0.08.sp,
              ),
            ),
            Text(
              '${availableBalance.toThousand()} VND',
              style: TextTheme.of(context).displaySmall!.copyWith(
                color: TextColors.textDefaultPrimary,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                height: (25 / 20).sp,
                letterSpacing: -0.45.sp,
              ),
            ),

            SizedBox(height: 24.h),

            PendingCommissionInfo(pendingCommission: pendingCommission),
          ],
        ),
      ),
    );
  }
}
