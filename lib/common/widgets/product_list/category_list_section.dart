import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart';
import 'package:app_smartedu_3220/features/product/domain/usecase/get_all_catalog_usecase.dart';
import 'package:flutter/material.dart';
import 'package:app_smartedu_3220/common/widgets/prototype_height.dart';
import 'package:app_smartedu_3220/common/widgets/product_list/category_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

class CategoryListSection extends StatefulWidget {
  const CategoryListSection({super.key, required this.catalogs});
  final List<CatalogEntity> catalogs;

  @override
  State<CategoryListSection> createState() => _CategoryListSectionState();
}

class _CategoryListSectionState extends State<CategoryListSection> {
  late final ScrollController _scrollCon;

  final int _limit = 10;

  @override
  void initState() {
    super.initState();

    _scrollCon = ScrollController()
      ..addListener(() {
        if (_scrollCon.position.pixels >= _scrollCon.position.maxScrollExtent) {
          context.read<PaginatorBloc<CatalogEntity, NoParam>>().add(
            LoadMore(usecase: sl<GetAllCatalogUsecase>(), limit: _limit),
          );
        }
      });
  }

  void _checkLoadMoreIfShortList() {
    if (!_scrollCon.hasClients) return;

    if (_scrollCon.position.maxScrollExtent == 0) {
      context.read<PaginatorBloc<CatalogEntity, NoParam>>().add(
        LoadMore(usecase: sl<GetAllCatalogUsecase>(), limit: _limit),
      );
    }
  }

  @override
  void dispose() {
    _scrollCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<
      PaginatorBloc<CatalogEntity, NoParam>,
      PaginatorState<CatalogEntity>
    >(
      listener: (context, state) {
        if (state.failure != null) {
          showAppToast(
            context,
            des: state.failure!.err,
            type: ToastificationType.error,
          );
          return;
        }

        if (state.isLoaded && state.items.isNotEmpty) {
          context.read<SelectBloc<int>>().add(
            Select(value: state.items.first.id ?? 0),
          );
        }
      },
      builder: (context, state) {
        if (state.isLoaded) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _checkLoadMoreIfShortList();
          });
        }

        if (state.isLoaded && state.items.isEmpty) {
          return Center(
            child: Text(
              "Chưa có dữ liệu",
              style: Theme.of(context).textTheme.labelMedium,
            ),
          );
        }

        if (state.failure != null) {
          return Center(
            child: Text(
              state.failure?.err ?? "",
              style: Theme.of(context).textTheme.labelMedium,
            ),
          );
        }

        return Padding(
          padding: EdgeInsets.only(top: 8.h, bottom: 8.h, left: 16.w),
          child: PrototypeHeight(
            prototype: const CategoryItem(title: 'title', isSelected: true),
            child: BlocBuilder<SelectBloc<int>, SelectState<int>>(
              builder: (context, selectState) {
                return ListView.separated(
                  controller: _scrollCon,
                  scrollDirection: Axis.horizontal,
                  itemCount: state.items.length,
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    return CategoryItem(
                      title: item.name ?? "",
                      isSelected: selectState.value == item.id,
                      onTap: () => context.read<SelectBloc<int>>().add(
                        Select(value: item.id ?? 0),
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => SizedBox(width: 12.w),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
