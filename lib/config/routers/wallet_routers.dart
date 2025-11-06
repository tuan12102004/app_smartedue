import 'package:app_smartedu_3220/features/wallet/presentation/pages/wallet_page_module.dart';
import 'package:go_router/go_router.dart';

import 'app_routers.dart';

class WalletRouters {
  WalletRouters._();

  static final GoRoute routes = GoRoute(
    path: '/wallet',
    pageBuilder: (context, state) =>
        buildPageWithSlideTransition(const WalletDashboardPage(), state),
    routes: [
      GoRoute(
        path: '/infomation',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const BeneficiaryInfoPage(), state),
        routes: [
          GoRoute(
            path: '/edit',
            pageBuilder: (context, state) => buildPageWithSlideTransition(
              const BeneficiaryInfoEditPage(),
              state,
            ),
          ),
        ],
      ),

      GoRoute(
        path: '/withdraw-request',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const WithdrawRequestPage(), state),
      ),

      GoRoute(
        path: '/commission-pending',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const PendingCommissionPage(), state),
      ),

      GoRoute(
        path: '/withdraw',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const WithdrawPage(), state),
      ),

      GoRoute(
        path: '/history',
        pageBuilder: (context, state) =>
            buildPageWithSlideTransition(const TransactionHistoryPage(), state),
      ),
    ],
  );
}
