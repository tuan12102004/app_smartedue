import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/profile/layouts/change_phone_mobile.dart';
import 'package:flutter/material.dart';

class ChangePhonePage extends StatelessWidget {
  const ChangePhonePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: ChangePhoneMobile(),
          tablet: ChangePhoneMobile(),
          desktop: ChangePhoneMobile(),
        ),
      ),
    );
  }
}
