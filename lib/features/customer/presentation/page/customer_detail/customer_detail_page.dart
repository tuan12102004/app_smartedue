import 'package:flutter/material.dart';
import '../../../../../common/widgets/unfocus_widget.dart';
import '../../../../../core/layouts/responsive_layout.dart';
import 'layouts/customer_detail_mobile.dart';

class CustomerDetailPage extends StatelessWidget {
  const CustomerDetailPage({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: const UnfocusWidget(
            child: ResponsiveLayout(
              mobile:  CustomerDetailMobile(),
              tablet:  Placeholder(),
              desktop:  Placeholder(),
            ))
    );
  }
}
