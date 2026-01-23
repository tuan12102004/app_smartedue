import 'package:flutter/material.dart';

import '../../../../../common/widgets/unfocus_widget.dart';
import '../../../../../core/layouts/responsive_layout.dart';
import '../../../domain/entites/customer_entity.dart';
import 'layouts/customer_edit_mobile.dart';

class CustomerEditInfoPage extends StatelessWidget {
  final CustomerEntity customer;

  const CustomerEditInfoPage({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: CustomerEditMobile(customer: customer),
          tablet: CustomerEditMobile(customer: customer),
          desktop: CustomerEditMobile(customer: customer),
        ),
      ),
    );
  }
}
