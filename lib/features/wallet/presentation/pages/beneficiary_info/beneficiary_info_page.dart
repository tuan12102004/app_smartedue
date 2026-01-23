import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/pages/beneficiary_info/layout/beneficiary_info_mobile.dart';
import 'package:flutter/material.dart';

class BeneficiaryInfoPage extends StatelessWidget {
  const BeneficiaryInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: ResponsiveLayout(
        mobile: BeneficiaryInfoMobile(),
        tablet: BeneficiaryInfoMobile(),
        desktop: BeneficiaryInfoMobile(),
      ),
    );
  }
}
