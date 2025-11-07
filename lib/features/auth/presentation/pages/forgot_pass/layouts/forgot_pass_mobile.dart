import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class ForgotPassMobile extends StatefulWidget {
  const ForgotPassMobile({super.key});

  @override
  State<ForgotPassMobile> createState() => _ForgotPassMobileState();
}

class _ForgotPassMobileState extends State<ForgotPassMobile> {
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
          'Quên mật khẩu',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        visibleBottom: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.w, 60.h, 16.w, 16.h),
          child: Column(
            spacing: 20.h,
            children: [
              SvgPicture.asset(
                AppVectors.calendar,
                width: 190.w,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: EdgeInsets.only(top: 20.h),
                child: Form(
                  key: _formKey,
                  child: CustomInputField(
                    controller: _emailCon,
                    hintText: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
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
              ),

              CustomAdaptiveButton(
                width: double.infinity,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    FocusScope.of(context).unfocus();
                    context.push(
                      '/auth/otp',
                      extra: {
                        'email': _emailCon.text.trim(),
                        'type': 'forgot_pass',
                        'onCompleted': (_) {
                          context.push('/auth/reset-password');
                        },
                      },
                    );
                  }
                },
                text: 'Tiếp tục',
                textColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
