import 'package:app_smartedu_3220/common/entities/product/attribute_variation_entity.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_detail_entity.dart';
import 'package:app_smartedu_3220/features/order/presentation/bloc/order/order_bloc.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/widgets/product_info_item.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/card_border.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/icon_info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductListCard extends StatelessWidget {
  const ProductListCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        return Visibility(
          visible:
              state.detailOrder != null &&
              state.detailOrder!.orderDetails!.isNotEmpty,
          child: CardBorder(
            children: [
              IconInfoRow(
                icon: Icons.local_mall_rounded,
                label: 'Danh sách',
                value: 'Sản phẩm',
                iconColor: IconColors.iconBrandPrimary,
              ),

              Divider(
                color: BorderColors.borderSeparatorNonOpaque,
                thickness: 0.5.h,
              ),

              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final product = state.detailOrder!.orderDetails![index];
                  return ProductInfoItem(
                    name: product.name ?? 'Chưa có',
                    variant: _attributeVariations(
                      product.attributeVariations ?? [],
                    ),
                    price: formatCurrency(product.price ?? 0),
                    commission: product.commissionType!.value == 1
                        ? "${formatCurrency(product.commissionAmount ?? 0)} (${product.commissionType!.name})"
                        : "${formatCurrency(product.commissionAmount ?? 0)} (${product.commissionValue}%)",
                  );
                },
                separatorBuilder: (context, index) => Divider(
                  color: BorderColors.borderSeparatorNonOpaque,
                  thickness: 0.5.h,
                ),
                itemCount: state.detailOrder!.orderDetails!.length,
              ),

              Divider(
                color: BorderColors.borderSeparatorNonOpaque,
                thickness: 0.5.h,
              ),

              Row(
                spacing: 20.w,
                children: [
                  Expanded(
                    child: Text(
                      "Tổng hoa hồng:",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: TextColors.textDefaultPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        _totalCommission(state.detailOrder!.orderDetails ?? []),
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              color: TextColors.textDefaultPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  String _attributeVariations(
    List<AttributeVariationEntity> attributeVariations,
  ) {
    if (attributeVariations.isEmpty) {
      return '';
    }
    return attributeVariations
        .map((element) => element.name ?? "")
        .where((name) => name.isNotEmpty)
        .join(" - ");
  }

  String _totalCommission(List<OrderDetailEntity> orderDetailList) {
    if (orderDetailList.isNotEmpty) {
      double total = 0;
      for (var element in orderDetailList) {
        total += (element.commissionAmount ?? 0);
      }

      return formatCurrency(total);
    } else {
      return '';
    }
  }
}
