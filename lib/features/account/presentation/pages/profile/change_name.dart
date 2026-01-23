import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/profile/layouts/change_name_mobile.dart';
import 'package:flutter/material.dart';

class ChangeNamePage extends StatelessWidget {
  const ChangeNamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: ChangeNameMobile(),
          tablet: ChangeNameMobile(),
          desktop: ChangeNameMobile(),
        ),
      ),
    );
  }
}
