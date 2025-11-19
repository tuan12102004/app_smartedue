import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/permission/permission_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/enums/dialog_type.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:app_smartedu_3220/features/customer/presentation/page/customer_list/customer_page.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:app_smartedu_3220/features/post/domain/usecase/get_posts_usecase.dart';
import 'package:app_smartedu_3220/features/home/presentation/blocs/home/home_bloc.dart';
import 'package:app_smartedu_3220/features/home/presentation/pages/home.dart';
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:app_smartedu_3220/features/notification/domain/usecase/get_all_noti_usecase.dart';
import 'package:app_smartedu_3220/features/notification/presentation/blocs/noti/noti_bloc.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_list_transactions_usecase.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/bloc/wallet/wallet_bloc.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/pages/wallet_dashboard/wallet_dashboard_page.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order/layouts/order_mobile.dart';
import 'package:app_smartedu_3220/features/account/presentation/pages/account/account.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/bottom_nav_tab.dart';
import '../widgets/bottom_nav.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  final PageController _pageCon = PageController();

  final List<BottomNavTab> _tabs = [
    BottomNavTab(
      title: 'Dashboard',
      icon: Icons.dashboard_rounded,
      child: HomePage(),
    ),
    BottomNavTab(
      title: 'Đơn hàng',
      icon: Icons.library_add_check_rounded,
      child: OrderMobile(),
    ),
    BottomNavTab(
      title: 'Khách hàng',
      icon: Icons.supervisor_account_rounded,
      child: CustomerPage(),
    ),
    BottomNavTab(
      title: 'Ví CTV',
      icon: Icons.wallet_rounded,
      child: WalletDashboardPage(),
    ),
    BottomNavTab(
      title: 'Tài khoản',
      icon: Icons.account_circle,
      child: AccountPage(),
    ),
  ];

  late final SelectBloc<int> _selectBloc;
  // late final PaginatorBloc<PostEntity, String> postBloc;

  @override
  void initState() {
    // postBloc = sl<PaginatorBloc<PostEntity, String>>()
    //   ..add(LoadInitial(usecase: sl<GetPostsUsecase>(), limit: 4));
    // postBloc = sl<PaginatorBloc<PostEntity, String>>()
    //   ..add(LoadInitial(usecase: sl<GetPostsUsecase>(), limit: 4, param: ""));
    _selectBloc = sl<SelectBloc<int>>()..add(Select(value: 0));
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: BackgroundColors.backgroundDefaultPrimary,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    super.initState();
  }

  @override
  void dispose() {
    _pageCon.dispose();
    _selectBloc.close();
    // postBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PermissionBloc>()..add(CheckPermissions()),
      child: BlocConsumer<PermissionBloc, PermissionState>(
        listenWhen: (prev, curr) => prev != curr,
        listener: (context, state) {
          state.maybeWhen(
            denied: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (context.mounted) {
                  showAppDialog(
                    context,
                    title: 'Cần quyền truy cập',
                    content:
                        'Ứng dụng cần quyền truy cập camera và thư viện ảnh để hoạt động. Vui lòng cấp quyền.',
                    type: DialogType.ok,
                    confirmText: 'Cấp quyền',
                    onConfirm: () {
                      context.read<PermissionBloc>().add(RequestPermissions());
                    },
                  );
                }
              });
            },
            permanentlyDenied: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (context.mounted) {
                  showAppDialog(
                    context,
                    title: 'Quyền bị từ chối vĩnh viễn',
                    content:
                        'Quyền truy cập đã bị từ chối vĩnh viễn. Vui lòng vào Settings để cấp quyền camera và thư viện ảnh.',
                    type: DialogType.okCancel,
                    confirmText: 'Mở Settings',
                    cancelText: 'Hủy',
                    onConfirm: () {
                      context.read<PermissionBloc>().add(OpenAppSettings());
                    },
                  );
                }
              });
            },
            failure: (failure) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (context.mounted) {
                  showAppDialog(
                    context,
                    title: 'Lỗi quyền truy cập',
                    content: failure.err,
                    type: DialogType.ok,
                  );
                }
              });
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            granted: () {
              return _buildMainScaffold(context);
            },
            orElse: () {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildMainScaffold(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => _selectBloc),
        BlocProvider(create: (_) => sl<HomeBloc>()..add(LoadDataHome())),
        BlocProvider(create: (_) => sl<ProfileBloc>()..add(GetDetailUser())),
        // BlocProvider.value(value: postBloc),
        BlocProvider(
          create: (_) =>
              sl<PaginatorBloc<PostEntity, String>>()
                ..add(LoadInitial(usecase: sl<GetPostsUsecase>(), limit: 4)),
        ),
        BlocProvider(create: (_) => sl<NotiBloc>()),
        BlocProvider(
          create: (_) =>
              sl<PaginatorBloc<NotiEntity, NoParam>>()
                ..add(LoadInitial(usecase: sl<GetAllNotiUsecase>(), limit: 10)),
        ),
        BlocProvider(create: (context) => sl<WalletBloc>()..add(GetBalance())),
        BlocProvider(
          create: (_) =>
              sl<PaginatorBloc<TransactionEntity, GetListTransactionsParams>>()
                ..add(
                  LoadInitial(
                    usecase: sl<GetListTransactionsUsecase>(),
                    limit: 10,
                  ),
                ),
        ),
      ],
      child: Scaffold(
        body: PageView.builder(
          controller: _pageCon,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, i) => _tabs[i].child,
        ),
        bottomNavigationBar: BlocBuilder<SelectBloc<int>, SelectState<int>>(
          builder: (_, state) {
            return BottomNav(
              currentTabIndex: state.value ?? 0,
              onTabSelected: (index) {
                _pageCon.jumpToPage(index);
                _selectBloc.add(Select(value: index));
              },
              tabs: _tabs,
            );
          },
        ),
      ),
    );
  }
}
