import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/customer/presentation/page/add_new_customer/add_new_customer_page.dart';
import '../../features/customer/presentation/page/customer_detail/customer_detail_page.dart';
import '../../features/customer/presentation/page/customer_edit_info/customer_edit_info.dart';
import 'app_routers.dart';

class CustomerRouters {
  CustomerRouters._();

  static final GoRoute routes = GoRoute(
    path: '/customer',
    pageBuilder: (context, state) =>
        buildPageWithSlideTransition(const SizedBox(), state),
    routes: [
      GoRoute(
        path: 'add-new-customer',
        pageBuilder: (context, state) {
          if (state.extra != null) {
            final extraData = state.extra as Map<String, dynamic>;
            return buildPageWithSlideTransition(
              AddNewCustomerPage(isOrder: extraData['isOrder']),
              state,
            );
          }
          return buildPageWithSlideTransition(AddNewCustomerPage(), state);
        },
      ),
      GoRoute(
        path: 'customer-detail',
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final detail = extra['detail'];
          return buildPageWithSlideTransition(
            CustomerDetailPage(detail: detail),
            state,
          );
        },
      ),
      GoRoute(
        path: 'customer-edit',
        pageBuilder: (context, state) {
          return buildPageWithSlideTransition(
            CustomerEditInfoPage(customer: state.extra as CustomerEntity),
            state,
          );
        },
      ),
    ],
  );
}
