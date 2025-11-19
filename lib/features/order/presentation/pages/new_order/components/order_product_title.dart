import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class OrderProductTitle extends StatelessWidget {
  const OrderProductTitle({
    super.key,
    required this.urlImg,
    required this.productName,
    required this.productVariant,
    required this.productPrice,
    required this.tapEdit,
    this.onDelete,
  });
  final String urlImg;
  final String productName;
  final String productVariant;
  final String productPrice;
  final void Function() tapEdit;
  final void Function()? onDelete;

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(1),
      endActionPane: ActionPane(
        motion: ScrollMotion(),
        extentRatio: 0.2,
        children: [
          CustomSlidableAction(
            flex: 1,
            onPressed: (context) {
              if (onDelete != null) {
                onDelete!();
              }
            },
            backgroundColor: BackgroundColors.backgroundErrorTertiary,
            // padding: EdgeInsets.zero,
            borderRadius: BorderRadius.circular(6.r),
            child: Icon(
              Icons.delete_rounded,
              color: IconColors.iconErrorPrimary,
            ),
          ),
        ],
      ),
      child: Row(
        spacing: 20.w,
        children: [
          Flexible(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: AspectRatio(
                aspectRatio: 1,
                child: CustomCachedImage(
                  imagePath: getNetworkImage(endPoint: urlImg),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Flexible(
            flex: 2,
            child: Column(
              spacing: 12.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  spacing: 6.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productName,
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: TextColors.textDefaultPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      spacing: 6.w,
                      children: [
                        Text(
                          productPrice,
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontWeight: FontWeight.w400,
                                color: TextColors.textDefaultPrimary,
                              ),
                        ),
                        Icon(
                          Icons.info_outline_rounded,
                          size: 20.w,
                          color: IconColors.iconBrandPrimary,
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  spacing: 10.w,
                  children: [
                    Expanded(
                      child: Text(
                        productVariant,
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              fontSize: 17.sp,
                              fontWeight: FontWeight.w400,
                              color: TextColors.textDefaultSecondary,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    CustomAdaptiveTapEffect(
                      onPressed: tapEdit,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 4.h,
                          horizontal: 10.w,
                        ),
                        child: Text(
                          "Chỉnh sửa",
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w400,
                                color: TextColors.textButtonPlain,
                              ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
