import 'dart:async';

import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart';
import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_category_tag.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_dropdown_selector.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_image_gallery.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_info_section.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_name_price.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_radio_selector.dart';
import 'package:app_smartedu_3220/common/widgets/product_list/category_list_section.dart';
import 'package:app_smartedu_3220/common/widgets/product_list/product_list_section.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/order/presentation/bloc/cart/cart_bloc.dart';
import 'package:app_smartedu_3220/features/product/domain/usecase/get_all_catalog_usecase.dart';
import 'package:app_smartedu_3220/features/product/domain/usecase/get_product_by_catalog_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class PickProductMobile extends StatefulWidget {
  const PickProductMobile({super.key});

  @override
  State<PickProductMobile> createState() => _PickProductMobileState();
}

class _PickProductMobileState extends State<PickProductMobile> {
  final SelectBloc<int> selectImgBloc = sl<SelectBloc<int>>()
    ..add(Select(value: 0));

  final SelectBloc<int> selectBloc = sl<SelectBloc<int>>();

  final SelectBloc<int> selectRadioBloc = sl<SelectBloc<int>>()
    ..add(Select(value: 0));

  final SelectBloc<int> catalogSelectBloc = sl<SelectBloc<int>>()
    ..add(Select(value: 0));

  final TextEditingController _searchCon = TextEditingController();

  final PaginatorBloc<CatalogEntity, NoParam> catalogBloc =
      sl<PaginatorBloc<CatalogEntity, NoParam>>()
        ..add(LoadInitial(usecase: sl<GetAllCatalogUsecase>(), limit: 10));

  late final PaginatorBloc<ProductEntity, GetProductByCatalogParam> productBloc;
  late final ScrollController _scrollCon;
  late final CartBloc _cartBloc;

  String? _currentKeyword;
  Timer? _debounce;
  bool _suppressListener = false;
  final int _limit = 10;

  @override
  void initState() {
    super.initState();
    _cartBloc = sl<CartBloc>();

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
    selectImgBloc.close();
    selectBloc.close();
    selectRadioBloc.close();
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
        BlocProvider.value(value: selectImgBloc),
        BlocProvider.value(value: selectBloc),
        BlocProvider.value(value: selectRadioBloc),
        BlocProvider.value(value: catalogSelectBloc),
        BlocProvider.value(value: catalogBloc),
        BlocProvider.value(value: productBloc),
        BlocProvider.value(value: _cartBloc),
      ],
      child: BlocListener<SelectBloc<int>, SelectState<int>>(
        listener: (context, state) {
          if (state.value != null && state.value != 0) {
            _loadInitialProduct();
          }
        },
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Thêm sản phẩm',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            visibleBottom: false,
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
                              spacing: 20.h,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: 16.w,
                                    left: 16.w,
                                    right: 16.w,
                                  ),
                                  child: CustomInputField(
                                    hintText: 'Tìm tên, mã sản phẩm',
                                    prefixIcon: Icon(
                                      Icons.search_rounded,
                                      color: IconColors.iconDefaultSecondary,
                                    ),
                                    fillColor:
                                        ElementColors.elementDefaultQuaternary,
                                    onChanged: (value) {},
                                  ),
                                ),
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
                                  isPick: true,
                                  productList: productState.items,
                                  onPressed: (ProductEntity product) {
                                    openModelBottomSheet(
                                      context,
                                      true,
                                      _buildBottomSheet(product),
                                    );
                                  },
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

  Widget _buildBottomSheet(ProductEntity product) {
    if (product.attributes == null || product.attributes!.isEmpty) {
      return _buildErrorBottomSheet(context, "Sản phẩm không có thuộc tính");
    }

    final typeAttribute = product.attributes!
        .where((attr) => attr.name != null && attr.name!.contains("Hình thức"))
        .firstOrNull;

    final choiceAttribute = product.attributes!
        .where((attr) => attr.name != null && attr.name!.contains("Lựa chọn"))
        .firstOrNull;

    if (selectRadioBloc.state.value == null ||
        selectRadioBloc.state.value == 0) {
      final typeDefault = typeAttribute?.variations.firstOrNull?.id ?? 0;
      selectRadioBloc.add(Select(value: typeDefault));
    }

    if (selectBloc.state.value == null || selectBloc.state.value == 0) {
      final choiceDefault = choiceAttribute?.variations.firstOrNull?.id ?? 0;
      selectBloc.add(Select(value: choiceDefault));
    }

    return BlocBuilder<SelectBloc<int>, SelectState<int>>(
      bloc: selectRadioBloc,
      builder: (context, radioState) {
        return BlocBuilder<SelectBloc<int>, SelectState<int>>(
          bloc: selectBloc,
          builder: (context, dropdownState) {
            final selectedType = radioState.value ?? 0;
            final selectedChoice = dropdownState.value ?? 0;

            if (product.variations == null || product.variations!.isEmpty) {
              return _buildErrorBottomSheet(
                context,
                "Sản phẩm không có biến thể",
              );
            }

            final validChoices = product.variations!
                .where(
                  (v) =>
                      v.attributeVariations.isNotEmpty &&
                      v.attributeVariations.any((a) => a.id == selectedType),
                )
                .expand(
                  (v) => v.attributeVariations
                      .where((a) => a.attributeId == choiceAttribute?.id)
                      .map((a) => a.id)
                      .whereType<int>(),
                )
                .toSet()
                .toList();

            final filteredChoiceItems = <int, String>{};
            if (choiceAttribute?.variations != null) {
              for (var c in choiceAttribute!.variations) {
                if (c.id != null &&
                    c.name != null &&
                    validChoices.contains(c.id)) {
                  filteredChoiceItems[c.id!] = c.name!;
                }
              }
            }

            final safeSelectedChoice = validChoices.contains(selectedChoice)
                ? selectedChoice
                : (validChoices.isNotEmpty ? validChoices.first : null);

            if (safeSelectedChoice != selectedChoice &&
                safeSelectedChoice != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                selectBloc.add(Select(value: safeSelectedChoice));
              });
            }

            final selectedVariation = product.variations!.firstWhere((v) {
              if (v.attributeVariations.isEmpty) return false;
              final ids = v.attributeVariations
                  .map((a) => a.id)
                  .whereType<int>()
                  .toList();
              return ids.contains(selectedType) &&
                  ids.contains(safeSelectedChoice ?? selectedChoice);
            }, orElse: () => product.variations!.first);

            return Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              width: double.infinity,
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height * 0.7,
                maxHeight: MediaQuery.of(context).size.height * 0.9,
              ),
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
                          "Sản phẩm",
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: TextColors.textDefaultPrimary,
                              ) ??
                              const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: TextColors.textDefaultPrimary,
                              ),
                        ),
                        CustomAdaptiveTapEffect(
                          onPressed: () {
                            context.pop();
                          },
                          child: CircleAvatar(
                            backgroundColor:
                                ElementColors.elementDefaultTertiary,
                            child: const Icon(
                              Icons.close_rounded,
                              color: IconColors.iconDefaultSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      spacing: 20.h,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProductImageGallery(
                          selectImgBloc: selectImgBloc,
                          listImg: product.images ?? [],
                        ),
                        if (product.catalogs != null &&
                            product.catalogs!.isNotEmpty)
                          ProductCategoryTag(
                            cateName: product.catalogs!.first.name ?? "",
                          ),
                        ProductNamePrice(
                          name: product.name ?? "",
                          price: formatCurrency(
                            selectedVariation.promotionPrice ?? 0,
                          ),
                        ),
                        if (typeAttribute != null &&
                            typeAttribute.variations.isNotEmpty)
                          ProductRadioSelector(
                            name: 'Hình thức',
                            selectRadioBloc: selectRadioBloc,
                            listChoices: typeAttribute.variations,
                          ),
                        if (choiceAttribute != null &&
                            filteredChoiceItems.isNotEmpty)
                          ProductDropdownSelector(
                            name: 'Lựa chọn',
                            selectBloc: selectBloc,
                            items: filteredChoiceItems,
                            value: safeSelectedChoice,
                          ),
                        if (product.desc != null && product.desc!.isNotEmpty)
                          ProductInfoSection(
                            name: 'Thông tin sản phẩm',
                            value: product.desc!,
                            isHtml: true,
                          ),
                        CustomAdaptiveButton(
                          onPressed: () {
                            final typeAttrName =
                                typeAttribute?.variations
                                    .firstWhere(
                                      (v) => v.id == selectedType,
                                      orElse: () =>
                                          typeAttribute.variations.first,
                                    )
                                    .name ??
                                '';

                            final choiceAttrName =
                                choiceAttribute?.variations
                                    .firstWhere(
                                      (v) => v.id == safeSelectedChoice,
                                      orElse: () =>
                                          choiceAttribute.variations.first,
                                    )
                                    .name ??
                                '';

                            // Thêm vào giỏ hàng
                            _cartBloc.add(
                              CartEvent.addToCart(
                                product: product,
                                selectedVariation: selectedVariation,
                                typeAttributeName: typeAttrName,
                                choiceAttributeName: choiceAttrName,
                              ),
                            );

                            context.pop();

                            showAppToast(
                              context,
                              des: 'Đã thêm sản phẩm vào giỏ hàng',
                              type: ToastificationType.success,
                            );
                          },
                          text: 'Thêm',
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
      },
    );
  }

  Widget _buildErrorBottomSheet(BuildContext context, String message) {
    return Container(
      padding: EdgeInsets.all(16.w),
      width: double.infinity,
      decoration: BoxDecoration(
        color: BackgroundColors.backgroundBottomSheetDefault,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.r),
          topRight: Radius.circular(12.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: 48.w, color: Colors.red),
          SizedBox(height: 16.h),
          Text(
            message,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          CustomAdaptiveButton(
            onPressed: () => context.pop(),
            text: 'Đóng',
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}
