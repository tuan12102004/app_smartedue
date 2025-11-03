import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCategoryTag extends StatelessWidget {
  const ProductCategoryTag({super.key, required this.cateName});
  final String cateName;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
                  decoration: BoxDecoration(
                    color: BackgroundColors.backgroundBrandTertiary,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 2.h,
                      horizontal: 8.w,
                    ),
                    child: Text(
                      cateName,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 13.sp,
                        color: TextColors.textBrandPrimary,
                      ),
                    ),
                  ),
                );
  }
}