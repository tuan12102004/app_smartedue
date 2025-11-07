import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/order_detail/widgets/product_info_item.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/card_border.dart';
import 'package:app_smartedu_3220/features/order/presentation/widgets/icon_info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductListCard extends StatelessWidget {
  const ProductListCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardBorder(
      children: [
        IconInfoRow(
          icon: Icons.local_mall_rounded,
          label: 'Danh sách',
          value: 'Sản phẩm',
          iconColor: IconColors.iconBrandPrimary,
        ),

        Divider(color: BorderColors.borderSeparatorNonOpaque, thickness: 0.5.h),

        ProductInfoItem(
          name: "Sản phẩm 1",
          variant: 'Biến thể 1',
          price: "20.600.000",
          commission: "2.000.000đ (8%)",
        ),

        Divider(color: BorderColors.borderSeparatorNonOpaque, thickness: 0.5.h),

        ProductInfoItem(
          name: "Sản phẩm 2",
          variant: 'Biến thể 2',
          price: "20.600.000",
          commission: "2.000.000đ (8%)",
        ),

        Divider(color: BorderColors.borderSeparatorNonOpaque, thickness: 0.5.h),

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
                  "4.000.000đ",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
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
    );
  }
}
