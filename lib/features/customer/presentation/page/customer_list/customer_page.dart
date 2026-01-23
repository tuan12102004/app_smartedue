import 'package:flutter/material.dart';
import '../../../../../common/widgets/unfocus_widget.dart';
import '../../../../../core/layouts/responsive_layout.dart';
import 'layouts/customer_mobile.dart';

class CustomerPage extends StatelessWidget {
  const CustomerPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: const CustomerMobile(),
          tablet: const CustomerMobile(),
          desktop: const CustomerMobile(),
        ),
      ),
    );
  }
}
