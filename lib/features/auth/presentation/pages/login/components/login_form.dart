import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/common/widgets/custom_pass_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.formKey,
    required this.phoneCon,
    required this.passCon,
    required this.phoneNode,
    required this.passNode,
    required this.onForgotPassword,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController phoneCon;
  final TextEditingController passCon;
  final FocusNode phoneNode;
  final FocusNode passNode;
  final VoidCallback onForgotPassword;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: 12.h,
        children: [
          CustomInputField(
            hintText: "Email/Số điện thoại",
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.next,
            controller: phoneCon,
            focusNode: phoneNode,
            onEditingComplete: () =>
                FocusScope.of(context).requestFocus(passNode),
          ),
          CustomPassField(
            paswordNode: passNode,
            paswordCon: passCon,
            hintText: 'Mật khẩu',
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              child: GestureDetector(
                onTap: onForgotPassword,
                child: Text(
                  "Quên mật khẩu",
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: ColorRamp.danube500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
