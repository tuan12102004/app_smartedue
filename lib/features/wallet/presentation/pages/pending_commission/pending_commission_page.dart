import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/pages/pending_commission/layout/pending_commission_mobile.dart';
import 'package:flutter/material.dart';

class PendingCommissionPage extends StatelessWidget {
  const PendingCommissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: ResponsiveLayout(
        mobile: PendingCommissionMobile(),
        tablet: PendingCommissionMobile(),
        desktop: PendingCommissionMobile(),
      ),
    );
  }
}
