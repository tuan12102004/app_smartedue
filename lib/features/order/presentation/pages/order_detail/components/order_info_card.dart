import 'package:app_smartedu_3220/common/enums/order_status.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/card_border.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/icon_info_row.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class OrderInfoCard extends StatelessWidget {
  const OrderInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardBorder(
      children: [
        Row(
          children: [
            Expanded(
              child: IconInfoRow(
                icon: Icons.list_alt_rounded,
                label: 'Mã đơn',
                value: 'MĐ09878',
                iconColor: IconColors.iconBrandPrimary,
              ),
            ),
            StatusBadge(status: OrderStatus.ordered),
          ],
        ),
        IconInfoRow(
          icon: Icons.watch_later,
          label: 'Thời gian tạo đơn',
          value: '12:00, 17/10/2025',
          iconColor: IconColors.iconBrandPrimary,
        ),
      ],
    );
  }
}
