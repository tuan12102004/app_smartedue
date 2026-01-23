import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/components/grid_view_posts.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePostsSection extends StatelessWidget {
  const HomePostsSection({super.key, this.onSeeMore});
  final VoidCallback? onSeeMore;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      PaginatorBloc<PostEntity, String>,
      PaginatorState<PostEntity>
    >(
      bloc: context.read<PaginatorBloc<PostEntity, String>>(),
      builder: (context, state) {
        return Column(
          spacing: 12.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Bài viết',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w600,
                    color: TextColors.textDefaultPrimary,
                  ),
                ),
                CustomAdaptiveTapEffect(
                  onPressed: onSeeMore ?? () {},
                  child: Text(
                    'Xem thêm',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: TextColors.textButtonPlain,
                    ),
                  ),
                ),
              ],
            ),
            state.items.isNotEmpty
                ? GridViewPosts(postEntities: state.items)
                : Center(
                    child: Text(
                      'Chưa có dữ liệu',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
          ],
        );
      },
    );
  }
}
