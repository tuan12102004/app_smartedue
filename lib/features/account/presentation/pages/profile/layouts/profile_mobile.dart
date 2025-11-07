import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/widgets/item_border.dart';
import 'package:flutter/material.dart';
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
        child: SingleChildScrollView(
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
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w400,
                                  color: TextColors.textDefaultSecondary,
                                ),
                          ),
                          Text(
                            "Mevivu 1903",
                            style: Theme.of(context).textTheme.titleMedium!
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
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w400,
                                  color: TextColors.textDefaultSecondary,
                                ),
                          ),
                          Text(
                            "mevivu***@gmail.com",
                            style: Theme.of(context).textTheme.titleMedium!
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
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w400,
                                  color: TextColors.textDefaultSecondary,
                                ),
                          ),
                          Text(
                            "*******010",
                            style: Theme.of(context).textTheme.titleMedium!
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
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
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
        ),
      ),
    );
  }
}
