import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/common/widgets/custom_label_with_input.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ChangeNameMobile extends StatefulWidget {
  const ChangeNameMobile({super.key});

  @override
  State<ChangeNameMobile> createState() => _ChangeNameMobileState();
}

class _ChangeNameMobileState extends State<ChangeNameMobile> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameCon = TextEditingController();

  @override
  void initState() {
    super.initState();
    final profile = sl<ProfileBloc>().state.profileEntity;
    if (profile != null) {
      _fullNameCon.text = profile.fullname ?? '';
    }
  }

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _fullNameCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ProfileBloc>(),
      child: BlocListener<ProfileBloc, ProfileState>(
        listener: _onListenerWhenChangeName,
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Họ và tên hiển thị',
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
                          title: 'Họ và tên hiển thị',
                          field: CustomInputField(
                            controller: _fullNameCon,
                            hintText: 'Nhập họ và tên hiển thị mới',
                          ),
                        ),

                        CustomAdaptiveButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              FocusScope.of(context).unfocus();
                              context.read<ProfileBloc>().add(
                                UpdateUser(
                                  fullName: _fullNameCon.text.trim(),
                                  email: null,
                                  phone: null,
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

  void _onListenerWhenChangeName(BuildContext context, ProfileState state) {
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
        context.pop();
        showAppToast(
          context,
          des: 'Cập nhật thành công',
          type: ToastificationType.success,
        );
      }
    }
  }
}
