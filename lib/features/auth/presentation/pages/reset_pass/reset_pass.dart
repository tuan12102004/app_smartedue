import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/reset_pass/layouts/reset_pass_mobile.dart';
import 'package:flutter/material.dart';

class ResetPassPage extends StatelessWidget {
  const ResetPassPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: ResetPassMobile(),
          tablet: Placeholder(),
          desktop: Placeholder(),
        ),
      ),
    );
  }
}
