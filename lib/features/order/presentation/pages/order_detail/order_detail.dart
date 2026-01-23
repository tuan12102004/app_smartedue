import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/layouts/order_detail_mobile.dart';
import 'package:flutter/material.dart';

class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: OrderDetailMobile(id: id),
          tablet: OrderDetailMobile(id: id),
          desktop: OrderDetailMobile(id: id),
        ),
      ),
    );
  }
}
