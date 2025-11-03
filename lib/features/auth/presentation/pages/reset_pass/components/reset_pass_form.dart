import 'package:app_smartedu_3220/common/widgets/custom_pass_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResetPassForm extends StatelessWidget {
  const ResetPassForm({
    super.key,
    required this.formKey,
    required this.passCon,
    required this.confirmPassCon,
    required this.passFocus,
    required this.confirmPassFocus,
  });
  final GlobalKey<FormState> formKey;
  final TextEditingController passCon;
  final TextEditingController confirmPassCon;
  final FocusNode passFocus;
  final FocusNode confirmPassFocus;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: 12.h,
        children: [
          CustomPassField(
            paswordCon: passCon,
            hintText: 'Mật khẩu',
            textInputAction: TextInputAction.next,
            paswordNode: passFocus,
            onEditingComplete: () =>
                FocusScope.of(context).requestFocus(confirmPassFocus),
          ),

          CustomPassField(
            paswordCon: confirmPassCon,
            hintText: 'Xác nhận mật khẩu',
            textInputAction: TextInputAction.done,
            paswordNode: confirmPassFocus,
            validator: (value) {
              if (value != passCon.text) {
                return 'Mật khẩu không khớp';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
