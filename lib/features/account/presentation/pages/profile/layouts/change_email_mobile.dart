import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/common/widgets/custom_label_with_input.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ChangeEmailMobile extends StatefulWidget {
  const ChangeEmailMobile({super.key});

  @override
  State<ChangeEmailMobile> createState() => _ChangeEmailMobileState();
}

class _ChangeEmailMobileState extends State<ChangeEmailMobile> {
  final _formKey = GlobalKey<FormState>();
  final _emailCon = TextEditingController();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _emailCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Email xác thực',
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
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 16.h,
              children: [
                CustomLabelWithInput(
                  title: 'Email',
                  field: CustomInputField(
                    controller: _emailCon,
                    hintText: 'Nhập email mới',
                    keyboardType: TextInputType.emailAddress,
                    validator: (val) {
                      final regex = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                      );
                      if (!regex.hasMatch(val!)) {
                        return 'Email không đúng định dạng';
                      }
                      return null;
                    },
                  ),
                ),

                CustomAdaptiveButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      FocusScope.of(context).unfocus();
                      context.push(
                        '/auth/otp',
                        extra: {
                          'email': _emailCon.text.trim(),
                          'type': 'authen',
                          'onCompleted': (_) {
                            showAppToast(
                              context,
                              des: 'Cập nhật thành công',
                              type: ToastificationType.success,
                            );
                            context.go('/home');
                          },
                        },
                      );
                    }
                  },
                  text: 'Tiếp tục',
                  textColor: TextColors.textButtonPrimary,
                  width: double.infinity,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
