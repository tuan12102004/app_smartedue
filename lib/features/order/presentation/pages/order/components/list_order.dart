import 'package:app_smartedu_3220/common/enums/order_status.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order/widgets/order_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListOrder extends StatelessWidget {
  const ListOrder({
    super.key,
    required this.scrollCon,
    required this.orderList,
  });
  final ScrollController scrollCon;
  final List<OrderEntity> orderList;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.h,
      children: [
        ListView.separated(
          controller: scrollCon,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return OrderItemCard(
              orderId: orderList[index].id ?? 0,
              orderCode: orderList[index].code ?? 'DH001',
              customerName: orderList[index].customer!.name ?? 'Nguyễn Văn A',
              phoneNumber: orderList[index].customer!.phone ?? '0123456789',
              productName:
                  orderList[index].orderDetails!.first.name ?? 'Sản phẩm 1',
              status: toOrderEnum(orderList[index].status ?? ""),
            );
          },
          itemCount: orderList.length,
          separatorBuilder: (context, index) => SizedBox(height: 16.h),
        ),
      ],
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
      case 'contract_completed':
        return OrderStatus.contractCompleted;
      case 'deploying':
        return OrderStatus.deploying;
      case 'deployment_completed':
        return OrderStatus.deploymentCompleted;
      case 'invoice_issued':
        return OrderStatus.invoiceIssued;
      case 'waiting_for_payment':
        return OrderStatus.waitingForPayment;
      default:
        throw Exception('Unknown order status: $this');
    }
  }
}
