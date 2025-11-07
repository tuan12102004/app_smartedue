import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/components/customer_info_card.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/components/order_info_card.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/components/product_list_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderDetailMobile extends StatelessWidget {
  const OrderDetailMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Chi tiết đơn hàng',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        visibleBottom: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            spacing: 16.h,
            children: [OrderInfoCard(), CustomerInfoCard(), ProductListCard()],
          ),
        ),
      ),
    );
  }
}
