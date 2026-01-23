import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:flutter/material.dart';

import 'layouts/add_new_customer_mobile.dart';

class AddNewCustomerPage extends StatelessWidget {
  const AddNewCustomerPage({super.key, this.isOrder = false});
  final bool isOrder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: AddNewCustomerModel(isOrder: isOrder),
          tablet: AddNewCustomerModel(isOrder: isOrder),
          desktop: AddNewCustomerModel(isOrder: isOrder),
        ),
      ),
    );
  }
}
