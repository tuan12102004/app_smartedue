import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TransactionItem extends StatelessWidget {
  final TransactionEntity transaction;
  final bool showBorder;

  const TransactionItem({
    super.key,
    required this.transaction,
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: showBorder
            ? Border(
                bottom: BorderSide(
                  width: 0.3.w,
                  color: BorderColors.borderDefaultDefault,
                ),
              )
            : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              transaction.type != null &&
                      !transaction.type!.contains('commission')
                  ? AppVectors.withdraw
                  : AppVectors.commission,
              width: 32.w,
              height: 32.w,
            ),

            SizedBox(width: 20.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TransactionRow(
                    withdraw:
                        transaction.type != null &&
                        !transaction.type!.contains('commission'),
                    money: transaction.amount ?? 0,
                    status: transaction.status ?? '',
                  ),

                  SizedBox(height: 12.h),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CurrentBalanceCard(
                        currentBalance: transaction.currentBalance ?? 0,
                        time:
                            transaction.type != null &&
                                !transaction.type!.contains('commission')
                            ? transaction.transferredAt != null
                                  ? DateTime.parse(
                                      transaction.transferredAt ?? '',
                                    )
                                  : DateTime.now()
                            : transaction.createdAt != null
                            ? DateTime.parse(transaction.createdAt ?? '')
                            : DateTime.now(),
                      ),

                      SizedBox(height: 6.h),

                      transaction.type != null &&
                              transaction.type!.contains('commission')
                          ? TransactionSmallLabel(
                              label: 'Đơn hàng: #${transaction.code}',
                            )
                          : TransactionSmallLabel(
                              label:
                                  'Thụ hưởng: ${transaction.bank != null ? transaction.bank!.bankAccountNumber : ''} - ${transaction.bank != null ? transaction.bank!.bankName : ''}',
                            ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
