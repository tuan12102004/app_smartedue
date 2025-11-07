import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/appbar_with_search.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/common/widgets/product_list/category_list_section.dart';
import 'package:app_smartedu_3220/common/widgets/product_list/product_list_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductListMobile extends StatefulWidget {
  const ProductListMobile({super.key});

  @override
  State<ProductListMobile> createState() => _ProductListMobileState();
}

class _ProductListMobileState extends State<ProductListMobile> {
  final SelectBloc<bool> isSearchBloc = sl<SelectBloc<bool>>()
    ..add(Select(value: false));
  final _searchCon = TextEditingController();

  @override
  void dispose() {
    _searchCon.dispose();
    isSearchBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider.value(value: isSearchBloc)],
      child: Scaffold(
        appBar: AppbarWithSearch(
          isSearchBloc: isSearchBloc,
          searchCon: _searchCon,
          title: 'Sản phẩm hệ thống',
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CategoryListSection(),
                ProductListSection(
                  isPick: false,
                  onPressed: () {
                    context.push('/home/product-detail', extra: {'id': 1});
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
