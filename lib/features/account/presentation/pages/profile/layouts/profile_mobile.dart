import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:app_smartedu_3220/features/account/presentation/widgets/item_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProfileMobile extends StatelessWidget {
  const ProfileMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Tài khoản bảo mật',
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
            if (state.profileEntity != null) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  spacing: 20.h,
                  children: [
                    ItemBorder(
                      onPressed: () {
                        context.push('/account/change-name');
                      },
                      padding: 12.w,
                      child: Row(
                        spacing: 6.w,
                        children: [
                          Expanded(
                            child: Column(
                              spacing: 2.h,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Họ và tên hiển thị",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        color: TextColors.textDefaultSecondary,
                                      ),
                                ),
                                Text(
                                  state.profileEntity!.fullname ?? "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        fontSize: 17.sp,
                                        fontWeight: FontWeight.w400,
                                        color: TextColors.textDefaultPrimary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 24.w,
                            color: IconColors.iconDefaultPrimary,
                          ),
                        ],
                      ),
                    ),
                    ItemBorder(
                      onPressed: () {
                        context.push('/account/change-email');
                      },
                      padding: 12.w,
                      child: Row(
                        spacing: 6.w,
                        children: [
                          Expanded(
                            child: Column(
                              spacing: 2.h,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Email xác thực",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        color: TextColors.textDefaultSecondary,
                                      ),
                                ),
                                Text(
                                  maskEmail(state.profileEntity!.email ?? ""),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        fontSize: 17.sp,
                                        fontWeight: FontWeight.w400,
                                        color: TextColors.textDefaultPrimary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 24.w,
                            color: IconColors.iconDefaultPrimary,
                          ),
                        ],
                      ),
                    ),
                    ItemBorder(
                      onPressed: () {
                        context.push('/account/change-phone');
                      },
                      padding: 12.w,
                      child: Row(
                        spacing: 6.w,
                        children: [
                          Expanded(
                            child: Column(
                              spacing: 2.h,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Số điện thoại đăng nhập",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        color: TextColors.textDefaultSecondary,
                                      ),
                                ),
                                Text(
                                  maskPhoneNumber(
                                    state.profileEntity!.phone ?? "",
                                  ),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        fontSize: 17.sp,
                                        fontWeight: FontWeight.w400,
                                        color: TextColors.textDefaultPrimary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 24.w,
                            color: IconColors.iconDefaultPrimary,
                          ),
                        ],
                      ),
                    ),
                    ItemBorder(
                      onPressed: () {
                        context.push('/account/change-password');
                      },
                      child: Row(
                        spacing: 6.w,
                        children: [
                          Expanded(
                            child: Text(
                              "Đổi mật khẩu",
                              style: Theme.of(context).textTheme.titleLarge!
                                  .copyWith(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w400,
                                    color: TextColors.textDefaultPrimary,
                                  ),
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 24.w,
                            color: IconColors.iconDefaultPrimary,
                          ),
                        ],
                      ),
                    ),

                    CustomAdaptiveTapEffect(
                      onPressed: () {
                        onDeleteAccount(context);
                      },
                      child: Text(
                        'Xóa tài khoản',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: TextColors.textErrorPrimary,
                        ),
                      ),
                    ),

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
                      width: double.infinity,
                    ),
                  ],
                ),
              );
            } else {
              return SizedBox();
            }
          },
        ),
      ),
    );
  }

  String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;

    final name = parts[0];
    final domain = parts[1];

    if (name.length <= 3) {
      return '${'*' * name.length}@$domain';
    }

    final maskedName = '${name.substring(0, name.length - 3)}***';
    return '$maskedName@$domain';
  }

  String maskPhoneNumber(String phoneNumber) {
    final visiblePart = phoneNumber.substring(phoneNumber.length - 3);
    final maskedPart = '*' * (phoneNumber.length - 3);
    return maskedPart + visiblePart;
  }
}
