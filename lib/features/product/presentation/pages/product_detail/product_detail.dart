import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/layouts/product_detail_mobile.dart';
import 'package:flutter/material.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: ProductDetailMobile(id: id),
          tablet: ProductDetailMobile(id: id),
          desktop: ProductDetailMobile(id: id),
        ),
      ),
    );
  }
}
