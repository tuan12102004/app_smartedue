import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_dropdown.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/common/widgets/custom_pass_field.dart';
import 'package:app_smartedu_3220/core/utils/text_formatter.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';

class RegisterForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameCon;
  final TextEditingController birthDayCon;
  final TextEditingController phoneCon;
  final TextEditingController emailCon;
  final TextEditingController passCon;
  final TextEditingController confirmPassCon;
  final FocusNode passFocus;
  final FocusNode confirmPassFocus;

  const RegisterForm({
    super.key,
    required this.formKey,
    required this.fullNameCon,
    required this.birthDayCon,
    required this.phoneCon,
    required this.emailCon,
    required this.passCon,
    required this.confirmPassCon,
    required this.passFocus,
    required this.confirmPassFocus,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: 12.h,
        children: [
          CustomInputField(
            hintText: "Họ tên",
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.next,
            controller: fullNameCon,
          ),

          BlocBuilder<SelectBloc<int>, SelectState<int>>(
            bloc: context.read<SelectBloc<int>>(),
            builder: (context, selectState) {
              return FormField<int>(
                initialValue: selectState.value,
                validator: (value) =>
                    value == null ? 'Vui lòng chọn giới tính' : null,
                builder: (field) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomDropdown<int>(
                      value: selectState.value,
                      items: {1: 'Nam', 2: 'Nữ'},
                      onChanged: (value) {
                        context.read<SelectBloc<int>>().add(
                          Select(value: value ?? 1),
                        );
                        field.didChange(value);
                      },
                      hintText: 'Giới tính',
                      borderButton: field.hasError
                          ? Border.all(width: 0.5.w, color: Colors.red)
                          : null,
                    ),
                    if (field.hasError)
                      Padding(
                        padding: EdgeInsets.only(left: 12.w, top: 6.h),
                        child: Text(
                          field.errorText ?? "",
                          style: Theme.of(context).textTheme.bodySmall!
                              .copyWith(
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.4,
                                color: Colors.red,
                              ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),

          CustomInputField(
            controller: birthDayCon,
            hintText: 'Ngày sinh',
            readOnly: true,
            onTap: () async => await _onPickDate(context),
            suffixIcon: Icon(Icons.edit_calendar, size: 22.sp),
          ),

          CustomInputField(
            controller: phoneCon,
            hintText: 'Số điện thoại',
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            inputFormatters: [TextFormatter.phoneFormat],
          ),

          CustomInputField(
            controller: emailCon,
            hintText: 'Email',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (val) {
              final regex = RegExp(
                r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
              );
              if (!regex.hasMatch(val!)) {
                return 'Email không đúng định dạng';
              }
              return null;
            },
            onEditingComplete: () =>
                FocusScope.of(context).requestFocus(passFocus),
          ),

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

          CustomAdaptiveButton(
            width: double.infinity,
            onPressed: () {
              if (formKey.currentState!.validate()) {
                FocusScope.of(context).unfocus();
                context.push(
                  '/auth/otp',
                  extra: {
                    'email': emailCon.text.trim(),
                    'type': 'authen',
                    'onCompleted': (_) {
                      showAppToast(
                        context,
                        des: 'Đăng ký thành công',
                        type: ToastificationType.success,
                      );
                      context.go('/home');
                    },
                  },
                );
              }
            },
            text: 'Đăng ký',
            textColor: Colors.white,
          ),
        ],
      ),
    );
  }

  Future<void> _onPickDate(BuildContext context) async {
    final pickedDate = await pickDate(
      context: context,
      lastDate: DateTime.now(),
      firstDate: DateTime(1900),
      initialDate: birthDayCon.text.isNotEmpty
          ? DateFormat('dd/MM/yyyy').parse(birthDayCon.text.trim())
          : null,
    );
    if (pickedDate != null) {
      birthDayCon.value = TextEditingValue(
        text: DateFormat('yyyy-MM-dd').format(pickedDate),
      );
    }
  }
}
