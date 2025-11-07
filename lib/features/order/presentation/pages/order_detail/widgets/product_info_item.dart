import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductInfoItem extends StatelessWidget {
  const ProductInfoItem({
    super.key,
    required this.name,
    required this.variant,
    required this.price,
    required this.commission,
  });
  final String name;
  final String variant;
  final String price;
  final String commission;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 14.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 20.w,
          children: [
            Expanded(
              child: Text(
                name,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: TextColors.textDefaultPrimary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  price,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: TextColors.textDefaultPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            variant,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontSize: 15.sp,
              color: TextColors.textDefaultTertiary,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Row(
          spacing: 20.w,
          children: [
            Expanded(
              child: Text(
                "Hoa hồng nhận được:",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: TextColors.textDefaultSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  commission,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: TextColors.textDefaultSecondary,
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
