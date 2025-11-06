import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.urlImg,
    required this.title,
    required this.description,
    required this.onPressed,
    required this.width,
    required this.isPick,
  });
  final String urlImg;
  final String title;
  final String description;
  final void Function() onPressed;
  final double width;
  final bool isPick;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      width: width,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 0.5.w,
            color: BorderColors.borderDefaultDefault,
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomCachedImage(imagePath: urlImg),
          Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12.h,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: TextColors.textDefaultPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: TextColors.textDefaultPrimary,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                CustomAdaptiveButton(
                  width: double.infinity,
                  onPressed: onPressed,
                  text: isPick ? 'Thêm sản phẩm' : 'Xem chi tiết',
                  textColor: TextColors.textButtonPrimary,
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  radius: 40.r,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
