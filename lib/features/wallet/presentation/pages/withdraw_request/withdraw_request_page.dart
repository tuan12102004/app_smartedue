import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/pages/withdraw_request/layout/withdraw_request_mobile.dart';
import 'package:flutter/material.dart';

class WithdrawRequestPage extends StatelessWidget {
  const WithdrawRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: ResponsiveLayout(
        mobile: WithdrawRequestMobile(),
        tablet: WithdrawRequestMobile(),
        desktop: WithdrawRequestMobile(),
      ),
    );
  }
}
