import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_category_tag.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_dropdown_selector.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_image_gallery.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_info_section.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_name_price.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_radio_selector.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/product/presentation/bloc/product/product_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ProductDetailMobile extends StatefulWidget {
  const ProductDetailMobile({super.key, required this.id});
  final int id;

  @override
  State<ProductDetailMobile> createState() => _ProductDetailMobileState();
}

class _ProductDetailMobileState extends State<ProductDetailMobile> {
  late final SelectBloc<int> selectImgBloc;
  late final SelectBloc<int> selectDropdownBloc;
  late final SelectBloc<int> selectRadioBloc;

  @override
  void initState() {
    super.initState();
    selectImgBloc = sl<SelectBloc<int>>()..add(Select(value: 0));
    selectDropdownBloc = sl<SelectBloc<int>>();
    selectRadioBloc = sl<SelectBloc<int>>();
  }

  @override
  void dispose() {
    selectImgBloc.close();
    selectDropdownBloc.close();
    selectRadioBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: selectImgBloc),
        BlocProvider.value(value: selectDropdownBloc),
        BlocProvider.value(value: selectRadioBloc),
        BlocProvider(
          create: (context) =>
              sl<ProductBloc>()..add(GetProductDetail(id: widget.id)),
        ),
      ],
      child: BlocListener<ProductBloc, ProductState>(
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
          } else if (state.detailProduct != null) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
              // final typeDefault =
              //     state.detailProduct!.attributes!
              //         .firstWhere((a) => a.name!.contains("Hình thức"))
              //         .variations
              //         .first
              //         .id ??
              //     0;

              // final choiceDefault =
              //     state.detailProduct!.attributes!
              //         .firstWhere((a) => a.name!.contains("Lựa chọn"))
              //         .variations
              //         .first
              //         .id ??
              //     0;

              // selectRadioBloc.add(Select(value: typeDefault));
              // selectDropdownBloc.add(Select(value: choiceDefault));
              final product = state.detailProduct!;

              final typeAttribute = product.attributes
                  ?.where(
                    (attr) =>
                        attr.name != null && attr.name!.contains("Hình thức"),
                  )
                  .firstOrNull;

              final choiceAttribute = product.attributes
                  ?.where(
                    (attr) =>
                        attr.name != null && attr.name!.contains("Lựa chọn"),
                  )
                  .firstOrNull;

              if (typeAttribute != null &&
                  typeAttribute.variations.isNotEmpty) {
                final typeDefault = typeAttribute.variations.first.id ?? 0;
                selectRadioBloc.add(Select(value: typeDefault));
              }

              if (choiceAttribute != null &&
                  choiceAttribute.variations.isNotEmpty) {
                final choiceDefault = choiceAttribute.variations.first.id ?? 0;
                selectDropdownBloc.add(Select(value: choiceDefault));
              }
            }
          }
        },
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Chi tiết sản phẩm',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            visibleBottom: false,
          ),
          body: BlocBuilder<ProductBloc, ProductState>(
            builder: (context, state) {
              if (state.detailProduct != null) {
                final product = state.detailProduct!;

                if (product.attributes == null || product.attributes!.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Text(
                        'Sản phẩm không có thuộc tính',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                // Sử dụng logic an toàn như NewOrderStep2
                final typeAttribute = product.attributes!
                    .where(
                      (attr) =>
                          attr.name != null && attr.name!.contains("Hình thức"),
                    )
                    .firstOrNull;

                final choiceAttribute = product.attributes!
                    .where(
                      (attr) =>
                          attr.name != null && attr.name!.contains("Lựa chọn"),
                    )
                    .firstOrNull;

                return BlocBuilder<SelectBloc<int>, SelectState<int>>(
                  bloc: selectRadioBloc,
                  builder: (context, radioState) {
                    return BlocBuilder<SelectBloc<int>, SelectState<int>>(
                      bloc: selectDropdownBloc,
                      builder: (context, dropdownState) {
                        // final selectedType = radioState.value;
                        // final selectedChoice = dropdownState.value;

                        // final validChoices = product.variations!
                        //     .where(
                        //       (v) => v.attributeVariations.any(
                        //         (a) => a.id == selectedType,
                        //       ),
                        //     )
                        //     .map(
                        //       (v) => v.attributeVariations
                        //           .firstWhere(
                        //             (a) => a.attributeId == choiceAttribute.id,
                        //           )
                        //           .id,
                        //     )
                        //     .toSet()
                        //     .toList();

                        // final filteredChoiceItems = {
                        //   for (var c in choiceAttribute.variations)
                        //     if (validChoices.contains(c.id)) c.id!: c.name!,
                        // };

                        // final safeSelectedChoice =
                        //     validChoices.contains(selectedChoice)
                        //     ? selectedChoice
                        //     : (validChoices.isNotEmpty
                        //           ? validChoices.first
                        //           : null);

                        // if (safeSelectedChoice != selectedChoice &&
                        //     safeSelectedChoice != null) {
                        //   WidgetsBinding.instance.addPostFrameCallback((_) {
                        //     selectDropdownBloc.add(
                        //       Select(value: safeSelectedChoice),
                        //     );
                        //   });
                        // }

                        // final selectedVariation = product.variations!
                        //     .firstWhere((v) {
                        //       final ids = v.attributeVariations
                        //           .map((a) => a.id)
                        //           .toList();
                        //       return ids.contains(selectedType) &&
                        //           ids.contains(selectedChoice);
                        //     }, orElse: () => product.variations!.first);
                        final selectedType = radioState.value ?? 0;
                        final selectedChoice = dropdownState.value ?? 0;

                        // Kiểm tra variations null hoặc empty
                        if (product.variations == null ||
                            product.variations!.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.w),
                              child: Text(
                                'Sản phẩm không có biến thể',
                                style: Theme.of(context).textTheme.bodyMedium,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                        }

                        // Logic lọc validChoices giống NewOrderStep2
                        final validChoices = product.variations!
                            .where(
                              (v) =>
                                  v.attributeVariations.isNotEmpty &&
                                  v.attributeVariations.any(
                                    (a) => a.id == selectedType,
                                  ),
                            )
                            .expand(
                              (v) => v.attributeVariations
                                  .where(
                                    (a) => a.attributeId == choiceAttribute?.id,
                                  )
                                  .map((a) => a.id)
                                  .whereType<int>(),
                            )
                            .toSet()
                            .toList();

                        // Tạo filteredChoiceItems an toàn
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

                        // Đảm bảo selectedChoice hợp lệ
                        final safeSelectedChoice =
                            validChoices.contains(selectedChoice)
                            ? selectedChoice
                            : (validChoices.isNotEmpty
                                  ? validChoices.first
                                  : null);

                        // Tự động cập nhật nếu selectedChoice không hợp lệ
                        if (safeSelectedChoice != selectedChoice &&
                            safeSelectedChoice != null) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            selectDropdownBloc.add(
                              Select(value: safeSelectedChoice),
                            );
                          });
                        }

                        // Tìm variation với logic an toàn
                        final selectedVariation = product.variations!
                            .firstWhere((v) {
                              if (v.attributeVariations.isEmpty) return false;
                              final ids = v.attributeVariations
                                  .map((a) => a.id)
                                  .whereType<int>()
                                  .toList();
                              return ids.contains(selectedType) &&
                                  ids.contains(
                                    safeSelectedChoice ?? selectedChoice,
                                  );
                            }, orElse: () => product.variations!.first);

                        return SafeArea(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.all(16.w),
                            child: Column(
                              spacing: 20.h,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ProductImageGallery(
                                  selectImgBloc: selectImgBloc,
                                  listImg: product.images!,
                                ),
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
                                    selectBloc: selectDropdownBloc,
                                    items: filteredChoiceItems,
                                    value: safeSelectedChoice,
                                  ),
                                ProductInfoSection(
                                  name: 'Hoa hồng cho CTV',
                                  value: buildCommissionText(
                                    selectedVariation.commissionType!.value ??
                                        0,
                                    selectedVariation.commissionValue ?? 0,
                                    selectedVariation.promotionPrice ?? 0,
                                  ),
                                  fontSizeContent: 17.sp,
                                  fontWeightContent: FontWeight.w600,
                                ),
                                ProductInfoSection(
                                  name: 'Thông tin sản phẩm',
                                  value: product.desc ?? "",
                                  isHtml: true,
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
              return SizedBox();
            },
          ),
        ),
      ),
    );
  }

  String buildCommissionText(
    int commissionType,
    double commissionValue,
    double promotionPrice,
  ) {
    if (commissionType == 1) {
      return formatCurrency(commissionValue);
    } else if (commissionType == 2) {
      return '${formatCurrency((promotionPrice * commissionValue) / 100)} - $commissionValue%';
    } else {
      return '';
    }
  }
}
