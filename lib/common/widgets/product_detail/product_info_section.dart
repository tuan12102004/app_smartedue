import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/widgets/title_and_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({
    super.key,
    required this.name,
    required this.value,
    this.fontSizeContent,
    this.fontWeightContent,
    this.isHtml = false
  });
  final String name;
  final String value;
  final double? fontSizeContent;
  final FontWeight? fontWeightContent;
  final bool isHtml;

  @override
  Widget build(BuildContext context) {
    return TitleAndContent(
      title: name,
      content: isHtml ? Html(
        data: value,
        style: {
          "p": Style(
            fontSize: FontSize(fontSizeContent ?? 16.sp),
            color: TextColors.textDefaultPrimary,
            fontWeight: fontWeightContent ?? FontWeight.w400,
          ),
        },
      ) : Text(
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
