import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.title,
    required this.isSelected,
    this.onTap,
  });
  final String title;
  final bool isSelected;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: isSelected ? BackgroundColors.backgroundBrandPrimary : null,
          border: isSelected
              ? null
              : Border.all(color: BorderColors.borderBrandDefault, width: 0.5.w),
        ),
        child: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            fontSize: 17.sp,
            fontWeight: FontWeight.w600,
            color: isSelected
                ? TextColors.textBrandOnbrand
                : TextColors.textBrandPrimary,
          ),
        ),
      ),
    );
  }
}
