import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/pages/beneficiary_info_edit/layout/beneficiary_info_edit_mobile.dart';
import 'package:flutter/material.dart';

class BeneficiaryInfoEditPage extends StatelessWidget {
  const BeneficiaryInfoEditPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: ResponsiveLayout(
        mobile: BeneficiaryInfoEditMobile(),
        tablet: BeneficiaryInfoEditMobile(),
        desktop: BeneficiaryInfoEditMobile(),
      ),
    );
  }
}
