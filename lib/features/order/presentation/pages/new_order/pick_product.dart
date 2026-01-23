import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/layouts/pick_product_mobile.dart';
import 'package:flutter/material.dart';

class PickProductPage extends StatelessWidget {
  const PickProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: PickProductMobile(),
          tablet: PickProductMobile(),
          desktop: PickProductMobile(),
        ),
      ),
    );
  }
}
