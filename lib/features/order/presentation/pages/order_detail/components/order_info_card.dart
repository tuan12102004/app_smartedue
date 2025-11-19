import 'package:app_smartedu_3220/common/enums/order_status.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/order/presentation/bloc/order/order_bloc.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/card_border.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/icon_info_row.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class OrderInfoCard extends StatelessWidget {
  const OrderInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        return Visibility(
          visible: state.detailOrder != null,
          child: CardBorder(
            children: [
              Row(
                children: [
                  Expanded(
                    child: IconInfoRow(
                      icon: Icons.list_alt_rounded,
                      label: 'Mã đơn',
                      value: state.detailOrder!.code ?? '',
                      iconColor: IconColors.iconBrandPrimary,
                    ),
                  ),
                  StatusBadge(
                    status: toOrderEnum(state.detailOrder!.status ?? ""),
                  ),
                ],
              ),
              IconInfoRow(
                icon: Icons.watch_later,
                label: 'Thời gian tạo đơn',
                // value: '12:00, 17/10/2025',
                value: DateFormat("HH:mm, dd/MM/yyyy").format(
                  DateTime.parse(
                    state.detailOrder!.createdAt ?? DateTime.now().toString(),
                  ).toUtc(),
                ),
                iconColor: IconColors.iconBrandPrimary,
              ),
            ],
          ),
        );
      },
    );
  }

  OrderStatus toOrderEnum(String status) {
    switch (status) {
      case 'customer_ordered':
        return OrderStatus.ordered;
      case 'customer_interested':
        return OrderStatus.interested;
      case 'paid':
        return OrderStatus.paid;
      case 'sale_contacted':
        return OrderStatus.contacted;
      case 'contract_submitted':
        return OrderStatus.submitted;
      case 'cancelled':
        return OrderStatus.cancelled;
      default:
        throw Exception('Unknown order status: $this');
    }
  }
}
