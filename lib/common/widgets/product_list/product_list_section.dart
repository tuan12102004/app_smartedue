import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app_smartedu_3220/common/components/product_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductListSection extends StatelessWidget {
  const ProductListSection({
    super.key,
    required this.isPick,
    this.onPressed,
    required this.productList,
  });
  final bool isPick;
  final void Function(ProductEntity product)? onPressed;
  final List<ProductEntity> productList;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: productList.length,
            itemBuilder: (context, index) => ProductCard(
              urlImg: productList[index].avatar ?? "",
              title: productList[index].name ?? "",
              description: productList[index].desc ?? "",
              onPressedAddNew: () => onPressed?.call(productList[index]),
              onPressedViewDetail: () {
                context.push(
                  '/home/product-detail',
                  extra: {'id': productList[index].id},
                );
              },
              width: double.infinity,
              isPick: isPick,
            ),
            separatorBuilder: (context, index) => SizedBox(height: 20.h),
          ),
        ],
      ),
    );
  }
}
