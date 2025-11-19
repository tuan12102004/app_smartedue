import 'dart:async';
import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/appbar_with_search.dart';
import 'package:app_smartedu_3220/common/widgets/product_list/category_list_section.dart';
import 'package:app_smartedu_3220/common/widgets/product_list/product_list_section.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart';
import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/features/product/domain/usecase/get_all_catalog_usecase.dart';
import 'package:app_smartedu_3220/features/product/domain/usecase/get_product_by_catalog_usecase.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductListMobile extends StatefulWidget {
  const ProductListMobile({super.key});

  @override
  State<ProductListMobile> createState() => _ProductListMobileState();
}

class _ProductListMobileState extends State<ProductListMobile> {
  final SelectBloc<bool> isSearchBloc = sl<SelectBloc<bool>>()
    ..add(Select(value: false));
  final SelectBloc<int> catalogSelectBloc = sl<SelectBloc<int>>()
    ..add(Select(value: 0));
  final TextEditingController _searchCon = TextEditingController();

  final PaginatorBloc<CatalogEntity, NoParam> catalogBloc =
      sl<PaginatorBloc<CatalogEntity, NoParam>>()
        ..add(LoadInitial(usecase: sl<GetAllCatalogUsecase>(), limit: 10));

  late final PaginatorBloc<ProductEntity, GetProductByCatalogParam> productBloc;
  late final ScrollController _scrollCon;

  String? _currentKeyword;
  Timer? _debounce;
  bool _suppressListener = false;
  final int _limit = 10;

  @override
  void initState() {
    super.initState();

    productBloc = sl<PaginatorBloc<ProductEntity, GetProductByCatalogParam>>();

    _searchCon.addListener(_onSearchChanged);

    _scrollCon = ScrollController()
      ..addListener(() {
        if (_scrollCon.position.pixels == _scrollCon.position.maxScrollExtent) {
          _loadMoreProduct();
        }
      });
  }

  @override
  void dispose() {
    isSearchBloc.close();
    catalogSelectBloc.close();
    catalogBloc.close();
    productBloc.close();
    _scrollCon.dispose();
    _searchCon.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_suppressListener) return;

    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 1200), () {
      final keyword = _searchCon.text.trim();
      _currentKeyword = keyword.isEmpty ? null : keyword;
      _loadInitialProduct();
    });
  }

  void _loadInitialProduct() {
    final cid = catalogSelectBloc.state.value;
    if (cid == null || cid == 0) return;

    productBloc.add(
      LoadInitial(
        usecase: sl<GetProductByCatalogUsecase>(),
        limit: _limit,
        param: GetProductByCatalogParam(cataId: cid, keyword: _currentKeyword),
      ),
    );
  }

  void _loadMoreProduct() {
    final cid = catalogSelectBloc.state.value;
    if (cid == null || cid == 0) return;

    productBloc.add(
      LoadMore(
        usecase: sl<GetProductByCatalogUsecase>(),
        limit: _limit,
        param: GetProductByCatalogParam(cataId: cid, keyword: _currentKeyword),
      ),
    );
  }

  Future<void> _onRefresh() async {
    _currentKeyword = null;

    _suppressListener = true;
    _searchCon.clear();
    _suppressListener = false;

    _loadInitialProduct();
    await productBloc.stream.firstWhere((e) => !e.isLoading);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: isSearchBloc),
        BlocProvider.value(value: catalogSelectBloc),
        BlocProvider.value(value: catalogBloc),
        BlocProvider.value(value: productBloc),
      ],
      child: BlocListener<SelectBloc<int>, SelectState<int>>(
        listener: (context, state) {
          if (state.value != null && state.value != 0) {
            _loadInitialProduct();
          }
        },
        child: Scaffold(
          appBar: AppbarWithSearch(
            isSearchBloc: isSearchBloc,
            searchCon: _searchCon,
            title: 'Sản phẩm hệ thống',
          ),
          body: SafeArea(
            child:
                BlocBuilder<
                  PaginatorBloc<CatalogEntity, NoParam>,
                  PaginatorState<CatalogEntity>
                >(
                  builder: (context, cataState) {
                    if (cataState.items.isNotEmpty &&
                        catalogSelectBloc.state.value == 0) {
                      catalogSelectBloc.add(
                        Select(value: cataState.items.first.id!),
                      );
                    }

                    return BlocBuilder<
                      PaginatorBloc<ProductEntity, GetProductByCatalogParam>,
                      PaginatorState<ProductEntity>
                    >(
                      builder: (context, productState) {
                        return RefreshIndicator(
                          onRefresh: _onRefresh,
                          child: SingleChildScrollView(
                            controller: _scrollCon,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CategoryListSection(catalogs: cataState.items),

                                if (productState.items.isEmpty &&
                                    !productState.isLoading)
                                  Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Text(
                                        _currentKeyword != null
                                            ? 'Không tìm thấy sản phẩm'
                                            : 'Chưa có dữ liệu',
                                      ),
                                    ),
                                  ),

                                ProductListSection(
                                  isPick: false,
                                  productList: productState.items,
                                ),

                                if (productState.isLoading)
                                  const Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
          ),
        ),
      ),
    );
  }
}
