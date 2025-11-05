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
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const AddNewCustomerPage(), state),
      ),
      GoRoute(
        path: 'customer-detail',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            CustomerDetailPage(id: extraData['id']),
            state,
          );
        },
      ),
      GoRoute(
        path: 'customer-edit',
        pageBuilder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return buildPageWithSlideTransition(
            CustomerEditInfoPage(
              id: extraData['id'],
              phone: extraData['phone'],
              name: extraData['name'],
              email: extraData['email'],
              gender: extraData['gender'],
              birthday: extraData['birthday'],
              customerType: extraData['customerType'],
              city: extraData['city'],
              ward: extraData['ward'],
              area: extraData['area'],
              unit: extraData['unit'],
              school: extraData['school'],
              position: extraData['position'],
              request: extraData['request'],
              note: extraData['note'],
            ),
            state,
          );
        },
      ),
    ],
  );
}
