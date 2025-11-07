import 'dart:math';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';

class TransactionHistoryMobile extends StatefulWidget {
  const TransactionHistoryMobile({super.key});

  @override
  State<TransactionHistoryMobile> createState() =>
      _TransactionHistoryMobileState();
}

class _TransactionHistoryMobileState extends State<TransactionHistoryMobile> {
  // * Fake data, Please delete it when you have real data.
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
      'type': Random().nextBool() ? 'withdraw' : 'commission',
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

  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _fromDateController.dispose();
    _toDateController.dispose();

    super.dispose();
  }

  Future<void> _onFilterPressed() async {
    _fromDateController.clear();
    _toDateController.clear();

    await showModalBottomSheet(
      context: context,
      builder: (context) {
        return TransactionHistoryFilterModal(
          fromDateController: _fromDateController,
          toDateController: _toDateController,
        );
      },
    );

    print('From: ${_fromDateController.text}');
    print('To: ${_toDateController.text}');

    // Todo: Add filter logic
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WalletAppBar(
        label: 'Lịch sử biến động',
        showLeading: true,
        showTrailing: true,
        showFilterAction: true,
        onFilterPressed: () async => _onFilterPressed(),
      ),
      body: ColoredBox(
        color: BackgroundColors.backgroundDefaultSecondary,
        child: SafeArea(
          child: TransactionList(
            enablePadding: true,
            transactions: transactionList,
          ),
        ),
      ),
    );
  }
}
