import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/widgets/title_and_content.dart';
import 'package:flutter/material.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({
    super.key,
    required this.name,
    required this.value,
    this.fontSizeContent,
    this.fontWeightContent,
  });
  final String name;
  final String value;
  final double? fontSizeContent;
  final FontWeight? fontWeightContent;

  @override
  Widget build(BuildContext context) {
    return TitleAndContent(
      title: name,
      content: Text(
        value,
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
          fontSize: fontSizeContent,
          color: TextColors.textDefaultPrimary,
          fontWeight: fontWeightContent,
        ),
      ),
    );
  }
}
