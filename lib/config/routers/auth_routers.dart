import 'package:app_smartedu_3220/features/auth/presentation/pages/forgot_pass/forgot_pass.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/login/login.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/otp/otp.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/register/register.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/reset_pass/reset_pass.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_routers.dart';

class AuthRouters {
  AuthRouters._();

  static final GoRoute routes = GoRoute(
    path: '/auth',
    pageBuilder: (context, state) =>
        buildPageWithSlideTransition(const SizedBox(), state),
    routes: [
      // Login Route
      GoRoute(
        path: 'login',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const LoginPage(), state),
      ),
      GoRoute(
        path: 'register',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const RegisterPage(), state),
      ),
      GoRoute(
        path: 'otp',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            OtpPage(
              email: extraData['email'],
              type: extraData['type'],
              onCompleted: extraData['onCompleted'],
            ),
            state,
          );
        },
      ),
      GoRoute(
        path: 'forgot-password',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const ForgotPassPage(), state),
      ),
      GoRoute(
        path: 'reset-password',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const ResetPassPage(), state),
      ),
    ],
  );
}
