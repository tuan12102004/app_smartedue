import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/login/components/or_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginButtons extends StatelessWidget {
  const LoginButtons({
    super.key,
    required this.onLogin,
    required this.onRegister,
  });

  final VoidCallback onLogin;
  final VoidCallback onRegister;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12.h,
      children: [
        CustomAdaptiveButton(
          onPressed: onLogin,
          text: 'Đăng nhập',
          width: double.infinity,
          textColor: Colors.white,
        ),

        const OrDivider(),

        CustomAdaptiveButton(
          onPressed: onRegister,
          text: 'Đăng ký',
          width: double.infinity,
          textColor: ColorRamp.danube500,
          backgroundColor: ColorRamp.danube50,
        ),
      ],
    );
  }
}
