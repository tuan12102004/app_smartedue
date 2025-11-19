import 'package:app_smartedu_3220/features/notification/presentation/pages/notification_detail/notification_detail.dart';
import 'package:app_smartedu_3220/features/notification/presentation/pages/notification_list/notification.dart';
import 'package:app_smartedu_3220/features/post/presentation/pages/post_detail/post_detail.dart';
import 'package:app_smartedu_3220/features/post/presentation/pages/post_list/post_list.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/product_detail.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_list/product_list.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_routers.dart';

class HomeRouters {
  HomeRouters._();

  static final GoRoute routes = GoRoute(
    path: '/home',
    pageBuilder: (context, state) =>
        buildPageWithSlideTransition(const SizedBox(), state),
    routes: [
      GoRoute(
        path: 'product-list',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const ProductListPage(), state),
      ),
      GoRoute(
        path: 'product-detail',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            ProductDetailPage(id: extraData['id']),
            state,
          );
        },
      ),
      GoRoute(
        path: 'post-list',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const PostListPage(), state),
      ),
      GoRoute(
        path: 'post-detail',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            PostDetailPage(id: extraData['id']),
            state,
          );
        },
      ),
      GoRoute(
        path: 'notification',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const NotificationPage(), state),
      ),
      GoRoute(
        path: 'notification-detail',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            NotificationDetailPage(id: extraData['id']),
            state,
          );
        },
      ),
    ],
  );
}
