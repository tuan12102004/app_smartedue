import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/common/widgets/custom_label_with_input.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/services/formatter_service.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ChangePhoneMobile extends StatefulWidget {
  const ChangePhoneMobile({super.key});

  @override
  State<ChangePhoneMobile> createState() => _ChangePhoneMobileState();
}

class _ChangePhoneMobileState extends State<ChangePhoneMobile> {
  final _formKey = GlobalKey<FormState>();
  final _phoneCon = TextEditingController();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _phoneCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Số điện thoại đăng nhập',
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
                  title: 'Số điện thoại',
                  field: CustomInputField(
                    controller: _phoneCon,
                    hintText: 'Nhập số điện thoại mới',
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [FormatterService.phoneFormatter],
                    validator: (val) {
                      if (val != null && val.length < 12) {
                        return 'Số điện thoại phải có 10 số';
                      }
                      return null;
                    },
                  ),
                ),

                CustomAdaptiveButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      FocusScope.of(context).unfocus();
                      showAppToast(
                        context,
                        des: 'Cập nhật thành công',
                        type: ToastificationType.success,
                      );
                      context.pop();
                    }
                  },
                  text: 'Lưu thay đổi',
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
