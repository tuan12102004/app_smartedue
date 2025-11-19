import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
    return BlocProvider.value(
      value: sl<ProfileBloc>(),
      child: Scaffold(
        appBar: WalletAppBar(
          label: 'Thông tin thụ hưởng',
          showTrailing: true,
          showEditAction: true,
          onEditPressed: () {
            context.push('/wallet/infomation/edit');
          },
        ),
        body: SafeArea(
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state.profileEntity != null) {
                return Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20.h,
                    children: [
                      LabelValueSection(
                        label: 'Ngân hàng',
                        value: state.profileEntity!.bank != null
                            ? state.profileEntity!.bank!.name ?? 'Chưa có'
                            : 'Chưa có',
                      ),

                      LabelValueSection(
                        label: 'Số tài khoản',
                        value:
                            state.profileEntity!.bankAccountNumber ?? 'Chưa có',
                      ),

                      LabelValueSection(
                        label: 'Tên người thụ hưởng',
                        value:
                            state.profileEntity!.bankAccountName ?? 'Chưa có',
                      ),
                    ],
                  ),
                );
              }
              return SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
