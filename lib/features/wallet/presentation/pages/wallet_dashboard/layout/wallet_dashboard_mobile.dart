import 'dart:math';
import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_list_transactions_usecase.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/bloc/wallet/wallet_bloc.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class WalletDashboardMobile extends StatefulWidget {
  const WalletDashboardMobile({super.key});

  @override
  State<WalletDashboardMobile> createState() => _WalletDashboardMobileState();
}

class _WalletDashboardMobileState extends State<WalletDashboardMobile> {
  final List<Map<String, dynamic>> transactionList = List.generate(5, (index) {
    final randomDate = DateTime.utc(
      2025,
      11,
      Random().nextInt(28) + 1,
      Random().nextInt(24),
      Random().nextInt(60),
      Random().nextInt(60),
      Random().nextInt(1000),
    );

    return {
      'id': index + 1,
      'date': index <= 2
          ? DateTime.now().toIso8601String()
          : randomDate.toIso8601String(),
      'type': Random().nextBool() ? 'withdraw' : 'commission',
      'money': 500000 + Random().nextInt(5000000 - 500000 + 1),
      'current_balance': 5000000 + Random().nextInt(10000000 - 5000000 + 1),
      'order_code': 'DH${Random().nextInt(999999).toString().padLeft(6, '0')}',
      'credit': '1233${Random().nextInt(999999).toString().padLeft(6, '0')}',
      'bank': [
        'ACB Bank',
        'Techcombank',
        'Vietcombank',
        'MBBank',
      ][Random().nextInt(4)],
    };
  });

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> onMorePressed(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      builder: (context) {
        return WalletActionModal();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<WalletBloc, WalletState>(
      listener: (context, state) {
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
        } else if (state.balance != null) {
          if (context.mounted) {
            if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
              context.pop();
            }
          }
        }
      },
      child: Scaffold(
        appBar: WalletAppBar(
          label: 'Ví CTV',
          showLeading: false,
          showTrailing: true,
          showMoreAction: true,
          onMorePressed: () async => await onMorePressed(context),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              children: [
                Column(
                  children: [
                    BlocBuilder<WalletBloc, WalletState>(
                      builder: (context, state) {
                        if (state.balance != null) {
                          return WalletBalanceInfo(
                            availableBalance: state.balance!.walletVnd ?? 0,
                            pendingCommission:
                                state.balance!.commissionPending ?? 0,
                          );
                        }
                        return SizedBox();
                      },
                    ),

                    SizedBox(height: 16.h),

                    WalletCustomButton(
                      label: 'Rút tiền',
                      onPressed: () {
                        context.push('/wallet/withdraw');
                      },
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                SectionHeader(
                  onPressed: () {
                    context.push('/wallet/history');
                  },
                  label: 'Biến động gần đây',
                ),

                SizedBox(height: 12.h),

                BlocBuilder<
                  PaginatorBloc<TransactionEntity, GetListTransactionsParams>,
                  PaginatorState<TransactionEntity>
                >(
                  builder: (context, state) {
                    return Expanded(
                      child: TransactionList(
                        enablePadding: false,
                        transactions: context
                            .read<
                              PaginatorBloc<
                                TransactionEntity,
                                GetListTransactionsParams
                              >
                            >()
                            .state
                            .items,
                        onRefresh: () async {
                          context.read<WalletBloc>().add(GetBalance());
                          context
                              .read<
                                PaginatorBloc<
                                  TransactionEntity,
                                  GetListTransactionsParams
                                >
                              >()
                              .add(
                                LoadInitial(
                                  usecase: sl<GetListTransactionsUsecase>(),
                                  limit: 10,
                                ),
                              );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
