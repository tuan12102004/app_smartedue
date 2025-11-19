import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/new_order_step1.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/new_order_step2.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/pick_product.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/order_detail.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_routers.dart';

class OrderRouters {
  OrderRouters._();

  static final GoRoute routes = GoRoute(
    path: '/order',
    pageBuilder: (context, state) =>
        buildPageWithSlideTransition(const SizedBox(), state),
    routes: [
      GoRoute(
        path: 'order-detail',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            OrderDetailPage(id: extraData['id']),
            state,
          );
        },
      ),
      GoRoute(
        path: 'new-order-step1',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const NewOrderStep1Page(), state),
      ),
      GoRoute(
        path: 'new-order-step2',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(NewOrderStep2Page(idCustomer: extraData['idCustomer']), state);
        },
      ),
      GoRoute(
        path: 'pick-product',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const PickProductPage(), state),
      ),
    ],
  );
}
