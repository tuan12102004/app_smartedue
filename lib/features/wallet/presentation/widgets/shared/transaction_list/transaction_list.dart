import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/history_transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionList extends StatelessWidget {
  // * Fake date, please delete when have real date
  final List<Map<String, dynamic>> transactions;
  final bool enablePadding;

  const TransactionList({
    super.key,
    required this.transactions,
    this.enablePadding = false,
  });

  List<HistoryTransactionEntity> grouped() {
    if (transactions.isEmpty) return [];

    final List<HistoryTransactionEntity> grouped = [];

    for (final transaction in transactions) {
      final DateTime parsed = DateTime.parse(transaction['date']);
      final DateTime keyDate = DateTime(parsed.year, parsed.month, parsed.day);

      final existed = grouped.firstWhere(
        (e) => e.date == keyDate,
        orElse: () => HistoryTransactionEntity(date: keyDate, transactions: []),
      );

      if (grouped.contains(existed)) {
        existed.transactions?.add(transaction);
      } else {
        grouped.add(
          HistoryTransactionEntity(date: keyDate, transactions: [transaction]),
        );
      }
    }

    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    final group = grouped();
    int itemIndex = 0;

    return CustomScrollView(
      slivers: () {
        final List<Widget> slivers = [];

        for (final item in group) {
          slivers.add(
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
                      TransactionDayHeader(date: item.date ?? DateTime.now()),

                      SizedBox(height: 8.h),
                    ],
                  ),
                ),
              ),
            ),
          );

          slivers.add(
            SliverList.separated(
              itemCount: item.transactions!.length,
              itemBuilder: (context, index) {
                final transaction = item.transactions![index];
                return ColoredBox(
                  color: BackgroundColors.backgroundDefaultPrimary,
                  child: Padding(
                    padding: enablePadding
                        ? EdgeInsets.only(left: 16.w, right: 16.w)
                        : EdgeInsets.zero,
                    child: TransactionItem(
                      withdraw: transaction['type'] == 'withdraw',
                      transaction: transaction,
                      showBorder: index != item.transactions!.length - 1,
                    ),
                  ),
                );
              },
              separatorBuilder: (_, __) => ColoredBox(
                color: BackgroundColors.backgroundDefaultPrimary,
                child: SizedBox(height: 8.h),
              ),
            ),
          );

          if (itemIndex != group.length - 1) {
            slivers.add(SliverToBoxAdapter(child: SizedBox(height: 20.h)));
          }

          itemIndex += 1.clamp(0, group.length - 1);
        }

        return slivers;
      }(),
    );
  }
}
