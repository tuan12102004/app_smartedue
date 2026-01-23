import 'package:app_smartedu_3220/common/enums/shared_prefs_key.dart';
import 'package:app_smartedu_3220/config/routers/home_routers.dart';
import 'package:app_smartedu_3220/config/routers/wallet_routers.dart';
import 'package:app_smartedu_3220/config/routers/order_routers.dart';
import 'package:app_smartedu_3220/config/routers/account_routers.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/services/shared_prefs_service.dart';
import 'package:app_smartedu_3220/core/utils/navigator_key_service.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/otp/otp.dart';
import 'package:app_smartedu_3220/features/navigation/presentation/page/navigation_page.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import 'auth_routers.dart';
import 'customer_routers.dart';

class AppRouters {
  AppRouters._();

  static final GoRouter routers = GoRouter(
    initialLocation: '/auth/login',
    navigatorKey: NavigatorKeyService.instance.navigatorKey,
    redirect: (context, state) {
      final String currrentPath = state.uri.path;
      final token = sl<SharedPrefsService>().getString(
        SharedPrefsKey.accessToken,
      );
      if (token == null || JwtDecoder.isExpired(token)) {
        return currrentPath.contains('/auth') || currrentPath.contains('/otp')
            ? null
            : '/auth/login';
      } else if (currrentPath.contains('/auth')) {
        return '/home';
      }
      return null;
    },
    routes: [
      // Auth routes
      AuthRouters.routes,
      CustomerRouters.routes,
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(NavigationPage(), state),
      ),
      GoRoute(
        path: '/otp',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            OtpPage(
              email: extraData['email'],
              type: extraData['type'],
              onCompleted: extraData['onCompleted'],
              useProfileBloc: extraData['useProfileBloc'] ?? false,
            ),
            state,
          );
        },
      ),

      HomeRouters.routes,

      WalletRouters.routes,
      OrderRouters.routes,
      AccountRouters.routes,
    ],
  );
}

// Slide transition
CustomTransitionPage buildPageWithSlideTransition(
  Widget child,
  GoRouterState state,
) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.ease;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}
