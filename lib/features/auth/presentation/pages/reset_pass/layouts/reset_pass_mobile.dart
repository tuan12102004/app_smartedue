import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/reset_pass/components/reset_pass_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ResetPassMobile extends StatefulWidget {
  const ResetPassMobile({super.key});

  @override
  State<ResetPassMobile> createState() => _ResetPassMobileState();
}

class _ResetPassMobileState extends State<ResetPassMobile> {
  final _formKey = GlobalKey<FormState>();
  final _passCon = TextEditingController();
  final _confirmPassCon = TextEditingController();

  final _passFocus = FocusNode();
  final _confirmPassFocus = FocusNode();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _passCon.dispose();
    _confirmPassCon.dispose();
    _passFocus.dispose();
    _confirmPassFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Tạo mật khẩu mới',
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
                child: ResetPassForm(
                  formKey: _formKey,
                  passCon: _passCon,
                  confirmPassCon: _confirmPassCon,
                  passFocus: _passFocus,
                  confirmPassFocus: _confirmPassFocus,
                ),
              ),
              CustomAdaptiveButton(
                width: double.infinity,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    FocusScope.of(context).unfocus();
                  }
                },
                text: 'Hoàn thành',
                textColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
