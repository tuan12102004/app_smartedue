import 'package:app_smartedu_3220/features/auth/presentation/pages/login/components/login_buttons.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/login/components/login_form.dart';
import 'package:app_smartedu_3220/features/auth/presentation/widgets/logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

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

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _phoneCon.dispose();
    _passCon.dispose();
    _phoneNode.dispose();
    _passNode.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      context.replace('/home');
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
    return SafeArea(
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
              LoginButtons(onLogin: _handleLogin, onRegister: _handleRegister),
            ],
          ),
        ),
      ),
    );
  }
}
