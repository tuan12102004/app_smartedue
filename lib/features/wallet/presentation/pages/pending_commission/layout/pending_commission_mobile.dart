import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_list_transactions_usecase.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

class PendingCommissionMobile extends StatefulWidget {
  const PendingCommissionMobile({super.key});

  @override
  State<PendingCommissionMobile> createState() =>
      _PendingCommissionMobileState();
}

class _PendingCommissionMobileState extends State<PendingCommissionMobile> {
  late final PaginatorBloc<TransactionEntity, GetListTransactionsParams>
  _pagiTransaction;
  late final ScrollController _scrollCon;

  final int _limit = 10;

  @override
  void initState() {
    super.initState();
    _pagiTransaction =
        sl<PaginatorBloc<TransactionEntity, GetListTransactionsParams>>()..add(
          LoadInitial(
            usecase: sl<GetListTransactionsUsecase>(),
            limit: _limit,
            param: GetListTransactionsParams(
              startDate: null,
              endDate: null,
              type: 'commission',
            ),
          ),
        );

    _scrollCon = ScrollController()
      ..addListener(() {
        if (_scrollCon.position.pixels == _scrollCon.position.maxScrollExtent) {
          _pagiTransaction.add(
            LoadMore<TransactionEntity, GetListTransactionsParams>(
              usecase: sl<GetListTransactionsUsecase>(),
              limit: _limit,
              param: GetListTransactionsParams(
                startDate: null,
                endDate: null,
                type: 'commission',
              ),
            ),
          );
        }
      });
  }

  void _loadInitial() {
    _pagiTransaction.add(
      LoadInitial(
        usecase: sl<GetListTransactionsUsecase>(),
        limit: _limit,
        param: GetListTransactionsParams(
          startDate: null,
          endDate: null,
          type: 'commission',
        ),
      ),
    );
  }

  void _onLoadMoreWhenTheDataHasNotOccupiedTheEntireScreen() {
    if (!_scrollCon.hasClients || _scrollCon.position.maxScrollExtent > 0) {
      return;
    }
    if (_scrollCon.position.pixels == 0) {
      _pagiTransaction.add(
        LoadMore<TransactionEntity, GetListTransactionsParams>(
          usecase: sl<GetListTransactionsUsecase>(),
          limit: _limit,
          param: GetListTransactionsParams(
            startDate: null,
            endDate: null,
            type: 'commission',
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _pagiTransaction.close();
    _scrollCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _pagiTransaction,
      child:
          BlocConsumer<
            PaginatorBloc<TransactionEntity, GetListTransactionsParams>,
            PaginatorState<TransactionEntity>
          >(
            listener: (context, state) {
              if (state.failure != null) {
                showAppToast(
                  context,
                  des: state.failure!.err,
                  type: ToastificationType.error,
                );
              }
            },
            builder: (context, state) {
              if (state.isLoaded) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _onLoadMoreWhenTheDataHasNotOccupiedTheEntireScreen();
                });
              }

              return Scaffold(
                appBar: CustomAppbar(
                  visibleBottom: true,
                  title: Text(
                    'Hoa hồng chờ xử lý',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                body: SafeArea(
                  child: ColoredBox(
                    color: BackgroundColors.backgroundDefaultSecondary,
                    child: SafeArea(
                      child: TransactionList(
                        enablePadding: true,
                        transactions: state.items,
                        scrollController: _scrollCon,
                        onRefresh: () async => _loadInitial(),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }
}
