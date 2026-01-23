import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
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
      constraints: BoxConstraints(minWidth: double.infinity),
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
        // appBar: WalletAppBar(
        //   label: 'Ví CTV',
        //   showLeading: false,
        //   showTrailing: true,
        //   showMoreAction: true,
        //   onMorePressed: () async => await onMorePressed(context),
        // ),
        appBar: CustomAppbar(
          visibleBottom: false,
          title: Text(
            'Ví CTV',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            CustomAdaptiveTapEffect(
              onPressed: () async => await onMorePressed(context),
              child: Icon(
                Icons.more_vert,
                color: IconColors.iconNavigationBarEnabled,
                size: 20.w,
              ),
            ),
          ],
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
