import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_otpcode_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:app_smartedu_3220/features/auth/presentation/widgets/logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OtpMobile extends StatefulWidget {
  const OtpMobile({
    super.key,
    required this.email,
    required this.type,
    this.onCompleted,
  });
  final String email;
  final String type;
  final void Function(String)? onCompleted;

  @override
  State<OtpMobile> createState() => _OtpMobileState();
}

class _OtpMobileState extends State<OtpMobile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Xác thực',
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
          child: SizedBox(
            width: double.infinity,
            child: Column(
              spacing: 20.h,
              children: [
                widget.type.contains('authen')
                    ? LogoWidget()
                    : SvgPicture.asset(
                        AppVectors.calendar,
                        width: 190.w,
                        fit: BoxFit.cover,
                      ),
                Column(
                  spacing: 16.h,
                  children: [
                    Column(
                      spacing: 8.h,
                      children: [
                        Text(
                          'Nhập mã xác thực',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontWeight: FontWeight.w700,
                                color: TextColors.textDefaultPrimary,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          'Một mã xác thực đã được gửi đến email ${widget.email.replaceRange(0, 7, "*****")}, vui lòng kiểm tra email của bạn.',
                          style: Theme.of(context).textTheme.bodyLarge!
                              .copyWith(
                                fontWeight: FontWeight.w400,
                                color: TextColors.textDefaultPrimary,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    CustomOtpcodeField(
                      // onCompleted: (val) {
                      //   if (!widget.type.contains('register')) {
                      //     context.push('/auth/reset-password');
                      //   }
                      // },
                      onCompleted: widget.onCompleted,
                    ),
                    CustomAdaptiveButton(
                      width: double.infinity,
                      onPressed: () {},
                      text: 'Gửi lại mã mới',
                      textColor: Colors.white,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
