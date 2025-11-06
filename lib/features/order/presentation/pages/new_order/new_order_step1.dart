import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/layouts/new_order_step1_mobile.dart';
import 'package:flutter/material.dart';

class NewOrderStep1Page extends StatelessWidget {
  const NewOrderStep1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: NewOrderStep1Mobile(),
          tablet: Placeholder(),
          desktop: Placeholder(),
        ),
      ),
    );
  }
}
