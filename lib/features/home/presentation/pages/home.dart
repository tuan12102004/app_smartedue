import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/home/presentation/layouts/home_mobile.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: HomeMobile(),
          tablet: Placeholder(),
          desktop: Placeholder(),
        ),
      ),
    );
  }
}
