import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_label_with_input.dart';
import 'package:app_smartedu_3220/common/widgets/custom_pass_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ChangePasswordMobile extends StatefulWidget {
  const ChangePasswordMobile({super.key});

  @override
  State<ChangePasswordMobile> createState() => _ChangePasswordMobileState();
}

class _ChangePasswordMobileState extends State<ChangePasswordMobile> {
  final _formKey = GlobalKey<FormState>();
  final _passOldCon = TextEditingController();
  final _passNewCon = TextEditingController();
  final _confirmPassCon = TextEditingController();

  final _passNewFocus = FocusNode();
  final _confirmPassFocus = FocusNode();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _passOldCon.dispose();
    _passNewCon.dispose();
    _confirmPassCon.dispose();
    _passNewFocus.dispose();
    _confirmPassFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ProfileBloc>(),
      child: BlocListener<ProfileBloc, ProfileState>(
        bloc: sl<ProfileBloc>(),
        listener: _onListenerWhenChangePass,
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Đổi mật khẩu',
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
                      title: 'Mật khẩu hiện tại',
                      field: CustomPassField(
                        paswordCon: _passOldCon,
                        hintText: 'Nhập mật khẩu hiện tại',
                        textInputAction: TextInputAction.next,
                        onEditingComplete: () =>
                            FocusScope.of(context).requestFocus(_passNewFocus),
                      ),
                    ),

                    CustomLabelWithInput(
                      title: 'Mật khẩu mới',
                      field: CustomPassField(
                        paswordCon: _passNewCon,
                        paswordNode: _passNewFocus,
                        hintText: 'Nhập mật khẩu mới',
                        textInputAction: TextInputAction.next,
                        onEditingComplete: () => FocusScope.of(
                          context,
                        ).requestFocus(_confirmPassFocus),
                      ),
                    ),

                    CustomLabelWithInput(
                      title: 'Xác nhận mật khẩu mới',
                      field: CustomPassField(
                        paswordCon: _confirmPassCon,
                        paswordNode: _confirmPassFocus,
                        hintText: 'Xác nhận mật khẩu mới',
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if (value != _passNewCon.text) {
                            return 'Mật khẩu không khớp';
                          }
                          return null;
                        },
                      ),
                    ),

                    BlocBuilder<ProfileBloc, ProfileState>(
                      bloc: sl<ProfileBloc>(),
                      builder: (context, state) {
                        return CustomAdaptiveButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              FocusScope.of(context).unfocus();
                              context.read<ProfileBloc>().add(
                                ChangePassword(
                                  oldPass: _passOldCon.text.trim(),
                                  newPass: _passNewCon.text.trim(),
                                  newPassCon: _confirmPassCon.text.trim(),
                                ),
                              );
                            }
                          },
                          text: 'Cập nhật',
                          textColor: TextColors.textButtonPrimary,
                          width: double.infinity,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onListenerWhenChangePass(BuildContext context, ProfileState state) {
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
    } else if (state.resultChangePass) {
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
