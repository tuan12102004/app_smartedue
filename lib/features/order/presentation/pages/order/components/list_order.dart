import 'package:app_smartedu_3220/common/enums/order_status.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order/widgets/order_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListOrder extends StatelessWidget {
  const ListOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.h,
      children: [
        OrderItemCard(
          orderId: 'DH001',
          customerName: 'Nguyễn Văn A',
          phoneNumber: '0123456789',
          productName: 'Sản phẩm 1',
          status: OrderStatus.ordered,
        ),
        OrderItemCard(
          orderId: 'DH002',
          customerName: 'Trần Thị B',
          phoneNumber: '0987654321',
          productName: 'Sản phẩm 2',
          status: OrderStatus.interested,
        ),
        OrderItemCard(
          orderId: 'DH001',
          customerName: 'Nguyễn Văn A',
          phoneNumber: '0123456789',
          productName: 'Sản phẩm 1',
          status: OrderStatus.paid,
        ),
        OrderItemCard(
          orderId: 'DH002',
          customerName: 'Trần Thị B',
          phoneNumber: '0987654321',
          productName: 'Sản phẩm 2',
          status: OrderStatus.contacted,
        ),
        OrderItemCard(
          orderId: 'DH001',
          customerName: 'Nguyễn Văn A',
          phoneNumber: '0123456789',
          productName: 'Sản phẩm 1',
          status: OrderStatus.submitted,
        ),
        OrderItemCard(
          orderId: 'DH002',
          customerName: 'Trần Thị B',
          phoneNumber: '0987654321',
          productName: 'Sản phẩm 2',
          status: OrderStatus.cancelled,
        ),
      ],
    );
  }
}
