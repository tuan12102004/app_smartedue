import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ForgotPassMobile extends StatefulWidget {
  const ForgotPassMobile({super.key});

  @override
  State<ForgotPassMobile> createState() => _ForgotPassMobileState();
}

class _ForgotPassMobileState extends State<ForgotPassMobile> {
  final _authBloc = sl<AuthBloc>();
  final _formKey = GlobalKey<FormState>();
  final _emailCon = TextEditingController();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _emailCon.dispose();
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _authBloc,
      child: BlocListener<AuthBloc, AuthState>(
        listener: _onListenToTheEventWhenCheckEmailPhone,
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Quên mật khẩu',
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
                    child: Form(
                      key: _formKey,
                      child: CustomInputField(
                        controller: _emailCon,
                        hintText: 'Email',
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        validator: (val) {
                          final regex = RegExp(
                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                          );
                          if (!regex.hasMatch(val!)) {
                            return 'Email không đúng định dạng';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),

                  BlocBuilder<AuthBloc, AuthState>(
                    bloc: _authBloc,
                    builder: (context, state) {
                      return CustomAdaptiveButton(
                        width: double.infinity,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            FocusScope.of(context).unfocus();
                            context.read<AuthBloc>().add(
                              CheckEmailPhoneExist(
                                phone: "",
                                email: _emailCon.text.trim(),
                              ),
                            );
                          }
                        },
                        text: 'Tiếp tục',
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

  void _onListenToTheEventWhenCheckEmailPhone(
    BuildContext context,
    AuthState state,
  ) {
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
    } else if (state.emailExist || state.phoneExist) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        context.push(
          '/otp',
          extra: {
            'email': _emailCon.text.trim(),
            'type': 'forgot_pass',
            'onCompleted': () {
              context.push(
                '/auth/reset-password',
                extra: {'email': _emailCon.text.trim()},
              );
            },
          },
        );
      }
    } else {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        showAppToast(
          context,
          des: "Email không tồn tại",
          type: ToastificationType.error,
        );
      }
    }
  }
}
