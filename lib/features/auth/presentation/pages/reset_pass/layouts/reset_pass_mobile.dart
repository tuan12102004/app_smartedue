import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/reset_pass/components/reset_pass_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ResetPassMobile extends StatefulWidget {
  const ResetPassMobile({super.key, required this.email});
  final String email;

  @override
  State<ResetPassMobile> createState() => _ResetPassMobileState();
}

class _ResetPassMobileState extends State<ResetPassMobile> {
  final _formKey = GlobalKey<FormState>();
  final _passCon = TextEditingController();
  final _confirmPassCon = TextEditingController();

  final _passFocus = FocusNode();
  final _confirmPassFocus = FocusNode();
  final _authBloc = sl<AuthBloc>();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _passCon.dispose();
    _confirmPassCon.dispose();
    _passFocus.dispose();
    _confirmPassFocus.dispose();
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _authBloc,
      child: BlocListener<AuthBloc, AuthState>(
        listener: _onListenToTheEventWhenResetPass,
        child: Scaffold(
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
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      return CustomAdaptiveButton(
                        width: double.infinity,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            FocusScope.of(context).unfocus();
                            context.read<AuthBloc>().add(
                              ForgotPass(
                                email: widget.email,
                                password: _passCon.text.trim(),
                                passwordConfirm: _confirmPassCon.text.trim(),
                              ),
                            );
                          }
                        },
                        text: 'Hoàn thành',
                        textColor: Colors.white,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onListenToTheEventWhenResetPass(BuildContext context, AuthState state) {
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
    } else if (state.resultForgotPass != null &&
        state.resultForgotPass!.isNotEmpty) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        showAppToast(
          context,
          des: 'Mật khẩu đã được cập nhật',
          type: ToastificationType.success,
        );
        context.go('/auth/login');
      }
    }
  }
}
