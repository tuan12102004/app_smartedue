import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:app_smartedu_3220/core/services/formatter_service.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TransactionItem extends StatelessWidget {
  // * Fake data, please fix when you have real data
  final Map<String, dynamic> transaction;
  final bool withdraw;
  final bool showBorder;

  const TransactionItem({
    super.key,
    required this.transaction,
    required this.withdraw,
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
              withdraw ? AppVectors.withdraw : AppVectors.commission,
              width: 32.w,
              height: 32.w,
            ),

            SizedBox(width: 20.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TransactionRow(
                    withdraw: withdraw,
                    money: (transaction['money'] as num).toDouble(),
                  ),

                  SizedBox(height: 12.h),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CurrentBalanceCard(
                        currentBalance: (transaction['current_balance'] as num)
                            .toDouble(),
                        time: DateTime.parse(transaction['date']),
                      ),

                      SizedBox(height: 6.h),

                      withdraw
                          ? TransactionSmallLabel(
                              label: 'Đơn hàng: #${transaction['order_code']}',
                            )
                          : TransactionSmallLabel(
                              label:
                                  'Thụ hưởng: ${FormatterService.creditFormatter.maskText(transaction['credit'])} - ${transaction['bank']}',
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
