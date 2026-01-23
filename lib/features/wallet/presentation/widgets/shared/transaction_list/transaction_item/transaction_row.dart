import 'package:app_smartedu_3220/common/extensions/double_extension.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionRow extends StatelessWidget {
  final bool withdraw;
  final double money;
  final String status;

  const TransactionRow({
    super.key,
    required this.withdraw,
    required this.money,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TransactionLargeLabel(
          label: withdraw ? 'Rút tiền' : 'Nhận hoa hồng',
          color: TextColors.textDefaultPrimary,
          fontWeight: FontWeight.w400,
        ),

        SizedBox(width: 8.w),

        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: TransactionLargeLabel(
              label: '${withdraw ? '-' : '+'}${money.toThousand()} VND',
              color: status.contains('pending')
                  ? TextColors.textWarningSecondary
                  : withdraw
                  ? TextColors.textErrorPrimary
                  : TextColors.textSuccessPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
