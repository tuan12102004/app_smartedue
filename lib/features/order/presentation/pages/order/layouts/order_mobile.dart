import 'dart:async';

import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_checkbox.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_search_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/usecase/get_order_list_usecase.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order/components/list_order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class OrderMobile extends StatefulWidget {
  const OrderMobile({super.key});

  @override
  State<OrderMobile> createState() => _OrderMobileState();
}

class _OrderMobileState extends State<OrderMobile> {
  final listStatus = {
    'customer_interested': 'Khách có nhu cầu',
    'sale_contacted': 'Sale liên hệ',
    'customer_ordered': 'Khách đặt hàng',
    'contract_completed': 'Hoàn thiện hợp đồng',
    'contract_submitted': 'Đã nộp hợp đồng',
    'deploying': 'Đang triển khai',
    'deployment_completed': 'Hoàn thành triển khai',
    'invoice_issued': 'Xuất hóa đơn',
    'waiting_for_payment': 'Chờ thanh toán',
    'paid': 'Đã thanh toán',
    'cancelled': 'Đã hủy',
  };
  final _searchCon = TextEditingController();
  late final SelectBloc<Set<String>> _selectBloc;
  late final PaginatorBloc<OrderEntity, GetOrderListParam> _orderListBloc;
  late final ScrollController _scrollCon;

  final int _limit = 10;
  Timer? _debounce;
  bool _suppressListener = false;

  @override
  void initState() {
    _selectBloc = sl<SelectBloc<Set<String>>>();
    _orderListBloc = sl<PaginatorBloc<OrderEntity, GetOrderListParam>>()
      ..add(
        LoadInitial(
          usecase: sl<GetOrderListUsecase>(),
          limit: _limit,
          param: _buildParam(),
        ),
      );

    _scrollCon = ScrollController()
      ..addListener(() {
        if (_scrollCon.position.pixels == _scrollCon.position.maxScrollExtent) {
          _loadMore();
        }
      });

    _searchCon.addListener(_onSearchChanged);

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (_scrollCon.hasClients == true) {
    //     if (_scrollCon.position.maxScrollExtent <= 0) {
    //       _onLoadMoreWhenTheDataHasNotOccupiedTheEntireScreen();
    //     }
    //   }
    // });
    super.initState();
  }

  @override
  void dispose() {
    _orderListBloc.close();
    _scrollCon.dispose();
    _searchCon.removeListener(_onSearchChanged);
    _searchCon.dispose();
    _debounce?.cancel();
    _selectBloc.close();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_suppressListener) return;

    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 1200), () {
      _loadInitial();
    });
  }

  void _loadInitial() {
    _orderListBloc.add(
      LoadInitial(
        usecase: sl<GetOrderListUsecase>(),
        limit: _limit,
        param: _buildParam(),
      ),
    );
  }

  void _loadMore() {
    _orderListBloc.add(
      LoadMore<OrderEntity, GetOrderListParam>(
        usecase: sl<GetOrderListUsecase>(),
        limit: _limit,
        param: _buildParam(),
      ),
    );
  }

  void _onLoadMoreWhenTheDataHasNotOccupiedTheEntireScreen() {
    if (!_scrollCon.hasClients || _scrollCon.position.maxScrollExtent > 0) {
      return;
    }
    if (_scrollCon.position.pixels == 0) {
      _orderListBloc.add(
        LoadMore<OrderEntity, GetOrderListParam>(
          usecase: sl<GetOrderListUsecase>(),
          limit: _limit,
          param: _buildParam(),
        ),
      );
    }
  }

  GetOrderListParam _buildParam() {
    final selected = _selectBloc.state.value ?? <String>{};
    final keyword = _searchCon.text.trim();

    return GetOrderListParam(
      status: selected.isEmpty ? null : selected.toList(),
      keyword: keyword.isNotEmpty ? keyword : null,
    );
  }

  Future<void> _onRefresh() async {
    _suppressListener = true;
    _debounce?.cancel();
    _searchCon.clear();
    _suppressListener = false;

    _loadInitial();
    await _orderListBloc.stream.firstWhere((s) => s.isLoading == false);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _selectBloc),
        BlocProvider.value(value: _orderListBloc),
      ],
      child:
          BlocConsumer<
            PaginatorBloc<OrderEntity, GetOrderListParam>,
            PaginatorState<OrderEntity>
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
                  leading: SizedBox(),
                  actions: [
                    Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: CustomAdaptiveTapEffect(
                        onPressed: () {
                          openModelBottomSheet(
                            context,
                            true,
                            _buildBottomSheet(),
                          );
                        },
                        child: Icon(
                          Icons.filter_list_rounded,
                          color: IconColors.iconNavigationBarEnabled,
                          size: 22.w,
                        ),
                      ),
                    ),
                  ],
                  title: Text(
                    'Đơn hàng',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  visibleBottom: false,
                ),
                floatingActionButton: FloatingActionButton(
                  onPressed: () {
                    context.push(
                      '/customer/add-new-customer',
                      extra: {'isOrder': true},
                    );
                    // context.push(
                    //   '/order/new-order-step2',
                    //   extra: {'idCustomer': 1},
                    // );
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(100.r)),
                  ),
                  child: Icon(Icons.add),
                ),
                body: SafeArea(
                  child: RefreshIndicator(
                    onRefresh: () async => _onRefresh(),
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(16.w),
                      physics: AlwaysScrollableScrollPhysics(),
                      child: Column(
                        spacing: 30.h,
                        children: [
                          CustomSearchField(
                            hintText: 'Tìm kiếm',
                            controller: _searchCon,
                          ),
                          ListOrder(
                            scrollCon: _scrollCon,
                            orderList: state.items,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }

  Widget _buildBottomSheet() {
    return BlocBuilder<SelectBloc<Set<String>>, SelectState<Set<String>>>(
      bloc: _selectBloc,
      builder: (context, state) {
        final selected = state.value ?? <String>{};

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          width: double.infinity,
          decoration: BoxDecoration(
            color: BackgroundColors.backgroundBottomSheetDefault,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              topRight: Radius.circular(12.r),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              spacing: 24.h,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Bộ lọc nâng cao",
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w700,
                        color: TextColors.textDefaultPrimary,
                      ),
                    ),
                    CustomAdaptiveTapEffect(
                      onPressed: () {
                        context.pop();
                        // _selectBloc.add(Select(value: <String>{}));
                        // _loadInitial();
                      },
                      child: CircleAvatar(
                        backgroundColor: ElementColors.elementDefaultTertiary,
                        child: Icon(
                          Icons.close_rounded,
                          color: IconColors.iconDefaultSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  spacing: 20.h,
                  children: [
                    for (var el in listStatus.entries) ...[
                      Row(
                        spacing: 2.w,
                        children: [
                          CustomAdaptiveCheckbox(
                            value: selected.contains(el.key),
                            onChanged: (checked) {
                              final newSelected = Set<String>.from(selected);
                              if (checked == true) {
                                newSelected.add(el.key);
                              } else {
                                newSelected.remove(el.key);
                              }
                              _selectBloc.add(Select(value: newSelected));
                            },
                          ),
                          Text(
                            el.value,
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  fontSize: 17.sp,
                                  color: TextColors.textDefaultPrimary,
                                ),
                          ),
                        ],
                      ),
                    ],

                    CustomAdaptiveButton(
                      onPressed: () {
                        context.pop();
                        _loadInitial();
                      },
                      text: 'Áp dụng',
                      width: double.infinity,
                      textColor: TextColors.textButtonPrimary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
