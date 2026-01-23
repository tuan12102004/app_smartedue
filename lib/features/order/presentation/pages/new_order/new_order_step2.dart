import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/layouts/new_order_step2_mobile.dart';
import 'package:flutter/material.dart';

class NewOrderStep2Page extends StatelessWidget {
  const NewOrderStep2Page({super.key, required this.idCustomer});
  final int idCustomer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: NewOrderStep2Mobile(idCustomer: idCustomer),
          tablet: NewOrderStep2Mobile(idCustomer: idCustomer),
          desktop: NewOrderStep2Mobile(idCustomer: idCustomer),
        ),
      ),
    );
  }
}
