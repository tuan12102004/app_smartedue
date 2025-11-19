import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/common/widgets/custom_label_with_input.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/services/formatter_service.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  void initState() {
    super.initState();
    final profile = sl<ProfileBloc>().state.profileEntity;
    if (profile != null) {
      _phoneCon.text = profile.phone ?? '';
    }
  }

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _phoneCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ProfileBloc>(),
      child: BlocListener<ProfileBloc, ProfileState>(
        listener: _onListenerWhenChangePhone,
        child: Scaffold(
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
              child: BlocBuilder<ProfileBloc, ProfileState>(
                builder: (context, state) {
                  return Form(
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
                              context.read<ProfileBloc>().add(
                                UpdateUser(
                                  fullName: null,
                                  email: null,
                                  phone: _phoneCon.text.trim().replaceAll(
                                    " ",
                                    "",
                                  ),
                                  bankId: null,
                                  bankAccountName: null,
                                  bankAccountNumber: null,
                                ),
                              );
                            }
                          },
                          text: 'Lưu thay đổi',
                          textColor: TextColors.textButtonPrimary,
                          width: double.infinity,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onListenerWhenChangePhone(BuildContext context, ProfileState state) {
    if (state.isLoading) {
      showAppLoading(context);
    } else if (state.failure != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        showAppToast(
          context,
          des: state.failure!.err,
          type: ToastificationType.error,
        );
      }
    } else if (state.resultUpdateUser) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        context.read<ProfileBloc>().add(GetDetailUser());
      }
    } else if (state.profileEntity != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        showAppToast(
          context,
          des: 'Cập nhật thành công',
          type: ToastificationType.success,
        );
        context.pop();
      }
    }
  }
}
