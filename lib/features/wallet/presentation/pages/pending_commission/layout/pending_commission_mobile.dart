import 'dart:math';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';

class PendingCommissionMobile extends StatefulWidget {
  const PendingCommissionMobile({super.key});

  @override
  State<PendingCommissionMobile> createState() =>
      _PendingCommissionMobileState();
}

class _PendingCommissionMobileState extends State<PendingCommissionMobile> {
  final List<Map<String, dynamic>> transactionList = List.generate(10, (index) {
    final randomDate = DateTime.utc(
      2025,
      11,
      Random().nextInt(28) + 1,
      Random().nextInt(24),
      Random().nextInt(60),
      Random().nextInt(60),
      Random().nextInt(1000),
    );

    return {
      'id': index + 1,
      'date': index <= 2
          ? DateTime.now().toIso8601String()
          : randomDate.toIso8601String(),
      'type': 'commission',
      'money': 500000 + Random().nextInt(5000000 - 500000 + 1),
      'current_balance': 5000000 + Random().nextInt(10000000 - 5000000 + 1),
      'order_code': 'DH${Random().nextInt(999999).toString().padLeft(6, '0')}',
      'credit': '1233${Random().nextInt(999999).toString().padLeft(6, '0')}',
      'bank': [
        'ACB Bank',
        'Techcombank',
        'Vietcombank',
        'MBBank',
      ][Random().nextInt(4)],
    };
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WalletAppBar(label: 'Hoa hồng chờ xử lý', showTrailing: false),
      body: SafeArea(
        child: ColoredBox(
          color: BackgroundColors.backgroundDefaultSecondary,
          child: SafeArea(
            child: TransactionList(
              enablePadding: true,
              transactions: transactionList,
            ),
          ),
        ),
      ),
    );
  }
}
