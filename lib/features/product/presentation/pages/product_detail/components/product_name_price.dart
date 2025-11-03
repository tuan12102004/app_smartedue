import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/widgets/title_and_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductNamePrice extends StatelessWidget {
  const ProductNamePrice({super.key, required this.name, required this.price});
  final String name;
  final String price;

  @override
  Widget build(BuildContext context) {
    return TitleAndContent(
      title: name,
      colorTitle: TextColors.textDefaultPrimary,
      fontSizeTitle: 20.sp,
      content: Text(
        price,
        style: Theme.of(context).textTheme.titleLarge!.copyWith(
          fontSize: 20.sp,
          color: TextColors.textDefaultPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
