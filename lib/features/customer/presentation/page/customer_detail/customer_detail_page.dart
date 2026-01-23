import 'package:flutter/material.dart';
import '../../../../../common/widgets/unfocus_widget.dart';
import '../../../../../core/layouts/responsive_layout.dart';
import '../../../domain/entites/customer_entity.dart';
import 'layouts/customer_detail_mobile.dart';

class CustomerDetailPage extends StatelessWidget {
  const CustomerDetailPage({super.key, required this.detail});
  final CustomerEntity detail;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: CustomerDetailMobile(customerId: detail.id ?? 0),
          tablet: CustomerDetailMobile(customerId: detail.id ?? 0),
          desktop: CustomerDetailMobile(customerId: detail.id ?? 0),
        ),
      ),
    );
  }
}
