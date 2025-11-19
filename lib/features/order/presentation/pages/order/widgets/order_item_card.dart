import 'package:app_smartedu_3220/common/enums/order_status.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/card_border.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/icon_info_row.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OrderItemCard extends StatelessWidget {
  const OrderItemCard({
    super.key,
    required this.orderId,
    required this.orderCode,
    required this.customerName,
    required this.phoneNumber,
    required this.productName,
    required this.status,
  });
  final int orderId;
  final String orderCode;
  final String customerName;
  final String phoneNumber;
  final String productName;
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    return CardBorder(
      children: [
        _buildHeader(context),
        IconInfoRow(
          icon: Icons.person,
          label: 'Khách hàng',
          value: customerName,
        ),
        IconInfoRow(
          icon: Icons.phone,
          label: 'Số điện thoại',
          value: phoneNumber,
        ),
        IconInfoRow(
          icon: Icons.local_mall_rounded,
          label: 'Sản phẩm',
          value: productName,
        ),
        CustomAdaptiveButton(
          onPressed: () {
            context.push('/order/order-detail', extra: {'id': orderId});
          },
          text: 'Chi tiết',
          width: double.infinity,
          textColor: TextColors.textButtonPrimary,
          radius: 40.r,
          padding: EdgeInsets.symmetric(vertical: 7.h, horizontal: 14.w),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 6.w,
                children: [
                  Text(
                    orderCode,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: TextColors.textDefaultSecondary,
                    ),
                  ),
                  CustomAdaptiveTapEffect(
                    onPressed: () {
                      onCopy(context, content: orderCode);
                    },
                    child: Icon(
                      Icons.content_copy_rounded,
                      color: IconColors.iconInfoPrimary,
                      size: 20.w,
                    ),
                  ),
                ],
              ),
              StatusBadge(status: status),
            ],
          ),
        ),
      ),
    );
  }
}
