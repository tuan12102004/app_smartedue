import 'dart:async';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/usecase/search_and_get_all_customer_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../common/blocs/paginator/paginator_bloc.dart';
import '../components/customer_list_item.dart';
import '../components/customer_search_field.dart';

class CustomerMobile extends StatefulWidget {
  const CustomerMobile({super.key});

  @override
  State<CustomerMobile> createState() => _CustomerMobileState();
}

class _CustomerMobileState extends State<CustomerMobile> {
  late final PaginatorBloc<CustomerEntity, SearchAndGetAllCustomerParams>
  _customerBloc;
  late final TextEditingController _searchCon;
  late final ScrollController _scrollCon;

  final int _limit = 10;
  String? _keyword;

  @override
  void initState() {
    super.initState();
    _customerBloc =
        PaginatorBloc<CustomerEntity, SearchAndGetAllCustomerParams>()..add(
          LoadInitial(
            usecase: sl<SearchAndGetAllCustomerUsecase>(),
            limit: _limit,
            param: _buildParams(),
          ),
        );
    _searchCon = TextEditingController();
    _scrollCon = ScrollController()
      ..addListener(() {
        if (_scrollCon.position.pixels == _scrollCon.position.maxScrollExtent) {
          _loadMore();
        }
      });
  }

  @override
  void dispose() {
    _customerBloc.close();
    _searchCon.dispose();
    _scrollCon.dispose();
    super.dispose();
  }

  SearchAndGetAllCustomerParams _buildParams({String? keyword}) {
    return SearchAndGetAllCustomerParams(
      keyword: keyword ?? _keyword,
      status: 3,
    );
  }

  void _loadMore() {
    _customerBloc.add(
      LoadMore(
        usecase: sl<SearchAndGetAllCustomerUsecase>(),
        limit: _limit,
        param: _buildParams(),
      ),
    );
  }

  void _onSearchChanged(String value) {
    final keyword = value.trim().isEmpty ? null : value.trim();
    _keyword = keyword;
    _customerBloc.add(
      LoadInitial(
        usecase: sl<SearchAndGetAllCustomerUsecase>(),
        limit: _limit,
        param: _buildParams(keyword: keyword),
      ),
    );
  }

  Future<void> _onRefresh() async {
    _customerBloc.add(
      LoadInitial(
        usecase: sl<SearchAndGetAllCustomerUsecase>(),
        limit: _limit,
        param: _buildParams(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _customerBloc,
      child:
          BlocBuilder<
            PaginatorBloc<CustomerEntity, SearchAndGetAllCustomerParams>,
            PaginatorState<CustomerEntity>
          >(
            builder: (context, state) {
              final customers = state.items;
              return Scaffold(
                appBar: CustomAppbar(
                  automaticallyImplyLeading: false,
                  visibleBottom: false,
                  title: Text(
                    'Khách hàng',
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w600,
                      color: TextColors.textNavigationBarDefault,
                    ),
                  ),
                ),
                body: SafeArea(
                  child: Column(
                    spacing: 8.h,
                    children: [
                      CustomerSearchField(
                        controller: _searchCon,
                        onChanged: _onSearchChanged,
                      ),
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: _onRefresh,
                          child: customers.isEmpty
                              ? ListView(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  children: [
                                    SizedBox(
                                      height: 300,
                                      child: Center(
                                        child: state.isLoading
                                            ? const CircularProgressIndicator()
                                            : Text(
                                                _keyword != null &&
                                                        _keyword!.isNotEmpty
                                                    ? 'Không tìm thấy khách hàng nào phù hợp'
                                                    : 'Không có khách hàng',
                                              ),
                                      ),
                                    ),
                                  ],
                                )
                              : ListView.separated(
                                  controller: _scrollCon,
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  itemCount:
                                      customers.length +
                                      (state.isLoadMore ? 1 : 0),
                                  separatorBuilder: (_, __) =>
                                      const SizedBox.shrink(),
                                  itemBuilder: (_, i) {
                                    if (i == customers.length &&
                                        state.isLoadMore) {
                                      return const Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 12,
                                        ),
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        ),
                                      );
                                    }

                                    final customer = customers[i];
                                    return CustomerListItem(
                                      image: customer.avatar ?? 'Chưa có ảnh',
                                      name: customer.fullname ?? 'Chưa có tên',
                                      phone: customer.phone ?? 'Chưa có SĐT',
                                      onTap: () async {
                                        final result = await context.push(
                                          '/customer/customer-detail',
                                          extra: {'detail': customer},
                                        );
                                        if (result == true) {
                                          await _onRefresh();
                                        }
                                      },
                                    );
                                  },
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
                floatingActionButton: GestureDetector(
                  onTap: () async {
                    final result = await context.push(
                      '/customer/add-new-customer',
                    );
                    if (result == true) {
                      await _onRefresh();
                    }
                  },
                  child: Container(
                    height: 50.h,
                    width: 50.w,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: BackgroundColors.backgroundButtonPrimary,
                    ),
                    child: Icon(
                      Icons.add,
                      color: IconColors.iconButtonPrimary,
                      size: 22.w,
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }
}
