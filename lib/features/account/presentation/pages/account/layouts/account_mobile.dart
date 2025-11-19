import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/account/components/avatar_and_name.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/account/components/list_account_items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountMobile extends StatelessWidget {
  const AccountMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        leading: SizedBox(),
        title: Text(
          'Tài khoản',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        visibleBottom: false,
      ),
      body: SafeArea(
        child: BlocBuilder<ProfileBloc, ProfileState>(
          bloc: sl<ProfileBloc>(),
          builder: (context, state) {
            if (state.profileEntity == null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Chưa có dữ liệu'),
                    CustomAdaptiveButton(
                      onPressed: () {
                        onLogout(context);
                      },
                      text: "Đăng xuất",
                      preffixWidget: Icon(
                        Icons.logout_rounded,
                        color: IconColors.iconErrorPrimary,
                        size: 22.w,
                      ),
                      textColor: TextColors.textErrorPrimary,
                      backgroundColor: BackgroundColors.backgroundErrorTertiary,
                      // width: double.infinity,
                    ),
                  ],
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async =>
                  context.read<ProfileBloc>().add(GetDetailUser()),
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  spacing: 12.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AvatarAndName(
                      urlAvt: getNetworkImage(
                        endPoint: state.profileEntity!.avatar ?? "",
                      ),
                      name: state.profileEntity!.fullname ?? "",
                    ),
                    ListAccountItems(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
