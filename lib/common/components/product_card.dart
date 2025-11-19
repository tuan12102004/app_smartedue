import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:app_smartedu_3220/common/widgets/prototype_height.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.urlImg,
    required this.title,
    required this.description,
    required this.onPressedAddNew,
    required this.onPressedViewDetail,
    required this.width,
    required this.isPick,
  });
  final String urlImg;
  final String title;
  final String description;
  final void Function() onPressedAddNew;
  final void Function() onPressedViewDetail;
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
          AspectRatio(
            aspectRatio: 16 / 9,
            child: CustomCachedImage(
              imagePath: getNetworkImage(endPoint: urlImg),
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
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
                // Text(
                //   description,
                //   style: Theme.of(context).textTheme.bodySmall!.copyWith(
                //     color: TextColors.textDefaultPrimary,
                //     fontWeight: FontWeight.w400,
                //   ),
                //   maxLines: 2,
                //   overflow: TextOverflow.ellipsis,
                // ),
                PrototypeHeight(
                  prototype: Html(
                    data:
                        '<p>Nền tảng quản lý & phân phối nội dung học tập số cho trường học, trung tâm đào tạo và doanh nghiệp.</p>',
                    style: {
                      "p": Style(
                        color: TextColors.textDefaultPrimary,
                        fontWeight: FontWeight.w400,
                        fontSize: FontSize(
                          Theme.of(context).textTheme.bodySmall!.fontSize ?? 14,
                        ),
                        maxLines: 2,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    },
                  ),
                  child: Html(
                    data: description,
                    style: {
                      "p": Style(
                        color: TextColors.textDefaultPrimary,
                        fontWeight: FontWeight.w400,
                        fontSize: FontSize(
                          Theme.of(context).textTheme.bodySmall!.fontSize ?? 14,
                        ),
                        maxLines: 2,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    },
                  ),
                ),
                CustomAdaptiveButton(
                  width: double.infinity,
                  onPressed: isPick ? onPressedAddNew : onPressedViewDetail,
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
