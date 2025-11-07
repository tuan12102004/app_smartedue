import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BeneficiaryInfoMobile extends StatefulWidget {
  const BeneficiaryInfoMobile({super.key});

  @override
  State<BeneficiaryInfoMobile> createState() => _BeneficiaryInfoMobileState();
}

class _BeneficiaryInfoMobileState extends State<BeneficiaryInfoMobile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WalletAppBar(
        label: 'Thông tin thụ hưởng',
        showTrailing: true,
        showEditAction: true,
        onEditPressed: () {
          context.push('/wallet/infomation/edit');
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20.h,
            children: [
              LabelValueSection(label: 'Ngân hàng', value: 'Mevivu Bank'),

              LabelValueSection(label: 'Số tài khoản', value: '090909090909'),

              LabelValueSection(
                label: 'Tên người thụ hưởng',
                value: 'Nguyễn Thanh Thành',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
