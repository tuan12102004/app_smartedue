import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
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
        appBar: CustomAppbar(
          visibleBottom: false,
          title: Text(
            'Thông tin thụ hưởng',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            CustomAdaptiveTapEffect(
              onPressed: () {
                context.push('/wallet/infomation/edit');
              },
              child: Icon(
                Icons.edit,
                color: IconColors.iconNavigationBarEnabled,
                size: 20.w,
              ),
            ),
          ],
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
