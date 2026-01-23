import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/pages/transaction_history/layout/transaction_history_mobile.dart';
import 'package:flutter/material.dart';

class TransactionHistoryPage extends StatelessWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: ResponsiveLayout(
        mobile: TransactionHistoryMobile(),
        tablet: TransactionHistoryMobile(),
        desktop: TransactionHistoryMobile(),
      ),
    );
  }
}
