import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class GridViewPosts extends StatelessWidget {
  const GridViewPosts({super.key, required this.postEntities, this.scrollController});
  final List<PostEntity> postEntities;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      controller: scrollController,
      crossAxisCount: 2,
      crossAxisSpacing: 12.w,
      mainAxisSpacing: 12.w,
      childAspectRatio: 0.7,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: List.generate(
        postEntities.length,
        (index) => _postCard(
          context,
          postEntities[index].image ?? "",
          postEntities[index].title ?? "",
          () {
            context.push(
              '/home/post-detail',
              extra: {'id': postEntities[index].id},
            );
          },
        ),
      ),
    );
  }

  Widget _postCard(
    BuildContext context,
    String urlImg,
    String title,
    void Function() onPressed,
  ) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        clipBehavior: Clip.antiAlias,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomCachedImage(
                imagePath: getNetworkImage(endPoint: urlImg),
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(6.w),
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w400,
                  color: TextColors.textDefaultPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 6.w, right: 6.w, bottom: 6.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Xem thêm',
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w500,
                      color: TextColors.textDefaultSecondary,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: IconColors.iconDefaultSecondary,
                    size: 12.w,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
