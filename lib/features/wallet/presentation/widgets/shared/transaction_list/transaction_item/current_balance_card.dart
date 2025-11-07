import 'package:app_smartedu_3220/common/extensions/double_extension.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

class CurrentBalanceCard extends StatelessWidget {
  final double currentBalance;
  final DateTime time;

  const CurrentBalanceCard({
    super.key,
    required this.currentBalance,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: TransactionSmallLabel(
            label: 'Số dư hiện tại: ${currentBalance.toThousand()} VND',
          ),
        ),

        TransactionSmallLabel(label: intl.DateFormat('HH:mm').format(time)),
      ],
    );
  }
}
