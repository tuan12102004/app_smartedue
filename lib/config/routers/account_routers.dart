import 'package:app_smartedu_3220/config/routers/app_routers.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/about_us/about_us.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/contact/contact.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/faq/faq.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/faq/faq_detail.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/policy/policy.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/profile/change_email.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/profile/change_name.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/profile/change_password.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/profile/change_phone.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AccountRouters {
  AccountRouters._();

  static final GoRoute routes = GoRoute(
    path: '/account',
    pageBuilder: (context, state) =>
        buildPageWithSlideTransition(const SizedBox(), state),
    routes: [
      GoRoute(
        path: 'policy',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const PolicyPage(), state),
      ),
      GoRoute(
        path: 'about-us',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const AboutUsPage(), state),
      ),
      GoRoute(
        path: 'contact',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const ContactPage(), state),
      ),
      GoRoute(
        path: 'profile',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const ProfilePage(), state),
      ),
      GoRoute(
        path: 'change-name',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const ChangeNamePage(), state),
      ),
      GoRoute(
        path: 'change-email',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const ChangeEmailPage(), state),
      ),
      GoRoute(
        path: 'change-phone',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const ChangePhonePage(), state),
      ),
      GoRoute(
        path: 'change-password',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const ChangePasswordPage(), state),
      ),
      GoRoute(
        path: 'faq',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const FaqPage(), state),
      ),
      GoRoute(
        path: 'faq-detail',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            FaqDetailPage(id: extraData['id']),
            state,
          );
        },
      ),
    ],
  );
}
