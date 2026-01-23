import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/faq/layouts/faq_detail_mobile.dart';
import 'package:flutter/material.dart';

class FaqDetailPage extends StatelessWidget {
  const FaqDetailPage({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: FaqDetailMobile(id: id),
          tablet: FaqDetailMobile(id: id),
          desktop: FaqDetailMobile(id: id),
        ),
      ),
    );
  }
}
