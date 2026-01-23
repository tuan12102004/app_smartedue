import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_bottom_button.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_category_tag.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_dropdown_selector.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_image_gallery.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_name_price.dart';
import 'package:app_smartedu_3220/common/widgets/product_detail/product_radio_selector.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/cart_item.dart';
import 'package:app_smartedu_3220/features/order/presentation/bloc/cart/cart_bloc.dart';
import 'package:app_smartedu_3220/features/order/presentation/bloc/order/order_bloc.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/components/order_product_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class NewOrderStep2Mobile extends StatefulWidget {
  const NewOrderStep2Mobile({super.key, required this.idCustomer});
  final int idCustomer;

  @override
  State<NewOrderStep2Mobile> createState() => _NewOrderStep2MobileState();
}

class _NewOrderStep2MobileState extends State<NewOrderStep2Mobile> {
  final SelectBloc<int> selectImgBloc = sl<SelectBloc<int>>()
    ..add(Select(value: 0));

  final SelectBloc<int> selectBloc = sl<SelectBloc<int>>();

  final SelectBloc<int> selectRadioBloc = sl<SelectBloc<int>>()
    ..add(Select(value: 0));

  late final CartBloc _cartBloc;
  late final OrderBloc _orderBloc;

  @override
  void initState() {
    super.initState();
    _cartBloc = sl<CartBloc>();
    _orderBloc = sl<OrderBloc>();
  }

  @override
  void dispose() {
    selectImgBloc.close();
    selectBloc.close();
    selectRadioBloc.close();
    _orderBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: selectImgBloc),
        BlocProvider.value(value: selectBloc),
        BlocProvider.value(value: selectRadioBloc),
        BlocProvider.value(value: _cartBloc),
        BlocProvider.value(value: _orderBloc),
      ],
      child: BlocListener<OrderBloc, OrderState>(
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
          } else if (state.isAddNewOrderSuccess) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
              _cartBloc.add(ClearCart());
              showAppToast(
                context,
                des: 'Đã thêm thành công',
                type: ToastificationType.success,
              );
              context.go('/home');
            }
          }
        },
        child: BlocBuilder<OrderBloc, OrderState>(
          bloc: _orderBloc,
          builder: (context, orderState) {
            return BlocBuilder<CartBloc, CartState>(
              bloc: _cartBloc,
              builder: (context, cartState) {
                return Scaffold(
                  appBar: CustomAppbar(
                    title: Text(
                      'Đơn hàng mới',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    visibleBottom: false,
                  ),
                  body: SafeArea(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        spacing: 20.h,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            spacing: 20.w,
                            children: [
                              Expanded(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color:
                                        BackgroundColors.backgroundBrandPrimary,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(8.r),
                                    ),
                                  ),
                                  child: SizedBox(height: 6.h),
                                ),
                              ),
                              Expanded(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color:
                                        BackgroundColors.backgroundBrandPrimary,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(8.r),
                                    ),
                                  ),
                                  child: SizedBox(height: 6.h),
                                ),
                              ),
                            ],
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              "Thông tin đơn hàng",
                              style: Theme.of(context).textTheme.titleMedium!
                                  .copyWith(
                                    fontSize: 15.sp,
                                    color: TextColors.textDefaultPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          if (cartState.items.isEmpty)
                            Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 40.h),
                                child: Text(
                                  'Chưa có sản phẩm trong giỏ hàng',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: TextColors.textDefaultSecondary,
                                      ),
                                ),
                              ),
                            )
                          else
                            ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final cartItem = cartState.items[index];
                                final product = cartItem.product;
                                final variation = cartItem.selectedVariation;

                                return OrderProductTitle(
                                  urlImg: product.images?.isNotEmpty == true
                                      ? product.images!.first.image ?? ''
                                      : product.avatar ?? '',
                                  productName: product.name ?? 'Sản phẩm',
                                  productVariant:
                                      '${cartItem.typeAttributeName} - ${cartItem.choiceAttributeName}',
                                  productPrice: formatCurrency(
                                    variation.promotionPrice ?? 0,
                                  ),
                                  tapEdit: () {
                                    _editCartItem(context, index, cartItem);
                                  },
                                  onDelete: () {
                                    _cartBloc.add(
                                      CartEvent.removeFromCart(index: index),
                                    );
                                    showAppToast(
                                      context,
                                      des: 'Đã xóa sản phẩm khỏi giỏ hàng',
                                      type: ToastificationType.error,
                                    );
                                  },
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: 20.h),
                              itemCount: cartState.items.length,
                            ),

                          CustomAdaptiveButton(
                            onPressed: () {
                              context.push("/order/pick-product");
                            },
                            text: "Thêm sản phẩm",
                            backgroundColor:
                                BackgroundColors.backgroundButtonSecondary,
                            textColor: TextColors.textButtonSecondary,
                            width: double.infinity,
                          ),
                        ],
                      ),
                    ),
                  ),
                  bottomNavigationBar: CustomBottomButton(
                    child: CustomAdaptiveButton(
                      onPressed: () {
                        if (cartState.items.isNotEmpty) {
                          context.read<OrderBloc>().add(
                            AddNewOrder(
                              idCustomer: widget.idCustomer,
                              cartItems: cartState.items,
                            ),
                          );
                        } else {
                          showAppToast(
                            context,
                            des: 'Vui lòng thêm sản phẩm',
                            type: ToastificationType.error,
                          );
                        }
                      },
                      text: "Lưu đơn hàng",
                      width: double.infinity,
                      padding: EdgeInsets.zero,
                      textColor: TextColors.textButtonPrimary,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _editCartItem(BuildContext context, int index, CartItem cartItem) {
    final product = cartItem.product;

    selectImgBloc.add(const Select(value: 0));

    final typeAttribute = product.attributes
        ?.where((attr) => attr.name != null && attr.name!.contains("Hình thức"))
        .firstOrNull;

    final choiceAttribute = product.attributes
        ?.where((attr) => attr.name != null && attr.name!.contains("Lựa chọn"))
        .firstOrNull;

    final currentTypeId =
        typeAttribute?.variations
            .firstWhere(
              (v) => v.name == cartItem.typeAttributeName,
              orElse: () => typeAttribute.variations.first,
            )
            .id ??
        0;

    final currentChoiceId =
        choiceAttribute?.variations
            .firstWhere(
              (v) => v.name == cartItem.choiceAttributeName,
              orElse: () => choiceAttribute.variations.first,
            )
            .id ??
        0;

    selectRadioBloc.add(Select(value: currentTypeId));
    selectBloc.add(Select(value: currentChoiceId));

    openModelBottomSheet(
      context,
      true,
      _buildEditBottomSheet(context, index, cartItem),
    );
  }

  Widget _buildEditBottomSheet(
    BuildContext context,
    int index,
    CartItem cartItem,
  ) {
    final product = cartItem.product;

    if (product.attributes == null || product.attributes!.isEmpty) {
      return _buildErrorBottomSheet(context, "Sản phẩm không có thuộc tính");
    }

    final typeAttribute = product.attributes!
        .where((attr) => attr.name != null && attr.name!.contains("Hình thức"))
        .firstOrNull;

    final choiceAttribute = product.attributes!
        .where((attr) => attr.name != null && attr.name!.contains("Lựa chọn"))
        .firstOrNull;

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
                          "Chỉnh sửa sản phẩm",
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

                            _cartBloc.add(
                              CartEvent.updateCartItem(
                                index: index,
                                product: product,
                                selectedVariation: selectedVariation,
                                typeAttributeName: typeAttrName,
                                choiceAttributeName: choiceAttrName,
                              ),
                            );

                            context.pop();
                            showAppToast(
                              context,
                              des: 'Đã cập nhật sản phẩm',
                              type: ToastificationType.success,
                            );
                          },
                          text: 'Cập nhật',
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
