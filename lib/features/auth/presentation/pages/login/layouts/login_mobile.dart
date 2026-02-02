import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/login/components/login_buttons.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/login/components/login_form.dart';
import 'package:app_smartedu_3220/features/auth/presentation/widgets/logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class LoginMobile extends StatefulWidget {
  const LoginMobile({super.key});

  @override
  State<LoginMobile> createState() => _LoginMobileState();
}

class _LoginMobileState extends State<LoginMobile> {
  final _formKey = GlobalKey<FormState>();

  final _phoneCon = TextEditingController();
  final _passCon = TextEditingController();

  final _phoneNode = FocusNode();
  final _passNode = FocusNode();
  final _authBloc = sl<AuthBloc>();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _phoneCon.dispose();
    _passCon.dispose();
    _phoneNode.dispose();
    _passNode.dispose();
    _authBloc.close();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      _authBloc.add(
        Login(phone: _phoneCon.text.trim(), password: _passCon.text.trim()),
      );
    }
  }

  void _handleRegister() {
    context.push('/auth/register');
  }

  void _handleForgotPassword() {
    context.push('/auth/forgot-password');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _authBloc,
      child: BlocListener<AuthBloc, AuthState>(
        listener: _onListenToTheEventWhenLoggingIn,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16.w, 60.w, 16.w, 16.w),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 20.h,
                children: [
                  LogoWidget(),
                  Padding(
                    padding: EdgeInsets.only(top: 20.w),
                    child: LoginForm(
                      formKey: _formKey,
                      phoneCon: _phoneCon,
                      passCon: _passCon,
                      phoneNode: _phoneNode,
                      passNode: _passNode,
                      onForgotPassword: _handleForgotPassword,
                    ),
                  ),
                  LoginButtons(
                    onLogin: _handleLogin,
                    onRegister: _handleRegister,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onListenToTheEventWhenLoggingIn(BuildContext context, AuthState state) {
    if (state.isLoading) {
      showAppLoading(context);
    } else if (state.failure != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        if (!state.unActiveAccount) {
          context.pop();
        }
        showAppToast(
          context,
          des: state.failure!.err,
          type: ToastificationType.error,
        );
      }
    } else if (state.updateTokenSuccess) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        if (mounted) {
          context.go('/home');
        }
      }
    } else if (state.accessToken != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        _authBloc.add(UpdateDeviceToken());
      }
    }
  }
}
