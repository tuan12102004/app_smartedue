import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/register/components/register_form.dart';
import 'package:app_smartedu_3220/features/auth/presentation/widgets/logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterMobile extends StatefulWidget {
  const RegisterMobile({super.key});

  @override
  State<RegisterMobile> createState() => _RegisterMobileState();
}

class _RegisterMobileState extends State<RegisterMobile> {
  final _authBloc = sl<AuthBloc>();
  final SelectBloc<int> _genderBloc = sl<SelectBloc<int>>();

  final _formKey = GlobalKey<FormState>();
  final _fullNameCon = TextEditingController();
  final _birthDayCon = TextEditingController();
  final _phoneCon = TextEditingController();
  final _emailCon = TextEditingController();
  final _passCon = TextEditingController();
  final _confirmPassCon = TextEditingController();

  final _passFocus = FocusNode();
  final _confirmPassFocus = FocusNode();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _phoneCon.dispose();
    _birthDayCon.dispose();
    _passCon.dispose();
    _fullNameCon.dispose();
    _emailCon.dispose();
    _confirmPassCon.dispose();
    _genderBloc.close();
    _passFocus.dispose();
    _confirmPassFocus.dispose();
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => _genderBloc),
        BlocProvider(create: (context) => _authBloc),
      ],
      child: Scaffold(
        appBar: CustomAppbar(
          title: Text(
            'Đăng ký',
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
            child: SizedBox(
              width: double.infinity,
              child: Column(
                spacing: 20.h,
                children: [
                  LogoWidget(),
                  Padding(
                    padding: EdgeInsetsGeometry.only(top: 20.h),
                    child: RegisterForm(
                      formKey: _formKey,
                      fullNameCon: _fullNameCon,
                      birthDayCon: _birthDayCon,
                      phoneCon: _phoneCon,
                      emailCon: _emailCon,
                      passCon: _passCon,
                      confirmPassCon: _confirmPassCon,
                      passFocus: _passFocus,
                      confirmPassFocus: _confirmPassFocus,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
