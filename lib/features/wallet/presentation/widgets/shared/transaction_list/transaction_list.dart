import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionList extends StatelessWidget {
  final List<TransactionEntity> transactions;
  final bool enablePadding;
  final ScrollController? scrollController;
  final Future<void> Function() onRefresh;

  const TransactionList({
    super.key,
    required this.transactions,
    this.enablePadding = false,
    this.scrollController,
    required this.onRefresh,
  });

  Map<DateTime, List<TransactionEntity>> _groupTransactionsByDate() {
    if (transactions.isEmpty) return {};

    final Map<DateTime, List<TransactionEntity>> grouped = {};

    for (final transaction in transactions) {
      if (transaction.createdAt == null ||
          (transaction.status != null &&
              transaction.status!.contains('cancelled'))) {
        continue;
      }

      final DateTime parsed = DateTime.parse(transaction.createdAt!);
      final DateTime keyDate = DateTime(parsed.year, parsed.month, parsed.day);

      if (grouped.containsKey(keyDate)) {
        grouped[keyDate]!.add(transaction);
      } else {
        grouped[keyDate] = [transaction];
      }
    }

    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    final groupedTransactions = _groupTransactionsByDate();
    final sortedDates = groupedTransactions.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          for (int i = 0; i < sortedDates.length; i++) ...[
            SliverToBoxAdapter(
              child: ColoredBox(
                color: BackgroundColors.backgroundDefaultPrimary,
                child: Padding(
                  padding: enablePadding
                      ? EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h)
                      : EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TransactionDayHeader(date: sortedDates[i]),
                      SizedBox(height: 8.h),
                    ],
                  ),
                ),
              ),
            ),

            SliverList.separated(
              itemCount: groupedTransactions[sortedDates[i]]!.length,
              itemBuilder: (context, index) {
                final transaction = groupedTransactions[sortedDates[i]]![index];

                return ColoredBox(
                  color: BackgroundColors.backgroundDefaultPrimary,
                  child: Padding(
                    padding: enablePadding
                        ? EdgeInsets.only(left: 16.w, right: 16.w)
                        : EdgeInsets.zero,
                    child: TransactionItem(
                      transaction: transaction,
                      showBorder:
                          index !=
                          groupedTransactions[sortedDates[i]]!.length - 1,
                    ),
                  ),
                );
              },
              separatorBuilder: (_, __) => ColoredBox(
                color: BackgroundColors.backgroundDefaultPrimary,
                child: SizedBox(height: 8.h),
              ),
            ),

            // Spacing between date groups
            if (i != sortedDates.length - 1)
              SliverToBoxAdapter(child: SizedBox(height: 20.h)),
          ],
        ],
      ),
    );
  }
}
