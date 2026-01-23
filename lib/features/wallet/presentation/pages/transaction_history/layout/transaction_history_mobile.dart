import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_list_transactions_usecase.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

class TransactionHistoryMobile extends StatefulWidget {
  const TransactionHistoryMobile({super.key});

  @override
  State<TransactionHistoryMobile> createState() =>
      _TransactionHistoryMobileState();
}

class _TransactionHistoryMobileState extends State<TransactionHistoryMobile> {
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  late final PaginatorBloc<TransactionEntity, GetListTransactionsParams>
  _pagiTransaction;
  late final ScrollController _scrollCon;

  final int _limit = 10;

  @override
  void initState() {
    super.initState();
    _pagiTransaction =
        sl<PaginatorBloc<TransactionEntity, GetListTransactionsParams>>()..add(
          LoadInitial(usecase: sl<GetListTransactionsUsecase>(), limit: _limit),
        );

    _scrollCon = ScrollController()
      ..addListener(() {
        if (_scrollCon.position.pixels == _scrollCon.position.maxScrollExtent) {
          _pagiTransaction.add(
            LoadMore<TransactionEntity, GetListTransactionsParams>(
              usecase: sl<GetListTransactionsUsecase>(),
              limit: _limit,
              param: GetListTransactionsParams(
                startDate: _fromDateController.text.trim(),
                endDate: _toDateController.text.trim(),
                type: null,
              ),
            ),
          );
        }
      });
  }

  void _loadInitial() {
    _pagiTransaction.add(
      LoadInitial(usecase: sl<GetListTransactionsUsecase>(), limit: _limit),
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
            startDate: _fromDateController.text.trim().isEmpty
                ? null
                : _fromDateController.text.trim(),
            endDate: _toDateController.text.trim().isEmpty
                ? null
                : _toDateController.text.trim(),
            type: null,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _fromDateController.dispose();
    _toDateController.dispose();
    _pagiTransaction.close();
    _scrollCon.dispose();
    super.dispose();
  }

  Future<void> _onFilterPressed() async {
    _fromDateController.clear();
    _toDateController.clear();

    await showModalBottomSheet(
      context: context,
      constraints: BoxConstraints(minWidth: double.infinity),
      builder: (context) {
        return TransactionHistoryFilterModal(
          fromDateController: _fromDateController,
          toDateController: _toDateController,
        );
      },
    );

    final from = _fromDateController.text.trim();
    final to = _toDateController.text.trim();

    _pagiTransaction.add(
      LoadInitial<TransactionEntity, GetListTransactionsParams>(
        usecase: sl<GetListTransactionsUsecase>(),
        limit: _limit,
        param: GetListTransactionsParams(
          startDate: from.isEmpty ? null : from,
          endDate: to.isEmpty ? null : to,
          type: null,
        ),
      ),
    );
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
                // appBar: WalletAppBar(
                //   label: 'Lịch sử biến động',
                //   showLeading: true,
                //   showTrailing: true,
                //   showFilterAction: true,
                //   onFilterPressed: () async => _onFilterPressed(),
                // ),
                appBar: CustomAppbar(
                  visibleBottom: true,
                  title: Text(
                    'Lịch sử biến động',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  actions: [
                    CustomAdaptiveTapEffect(
                      onPressed: () async => await _onFilterPressed(),
                      child: Icon(
                        Icons.filter_list_rounded,
                        color: IconColors.iconNavigationBarEnabled,
                        size: 20.w,
                      ),
                    ),
                  ],
                ),
                body: ColoredBox(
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
              );
            },
          ),
    );
  }
}
