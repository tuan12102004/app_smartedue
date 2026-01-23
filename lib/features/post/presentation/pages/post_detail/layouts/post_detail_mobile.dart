import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/post/presentation/bloc/post/post_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class PostDetailMobile extends StatelessWidget {
  const PostDetailMobile({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PostBloc>()..add(GetDetailPost(id: id)),
      child: BlocListener<PostBloc, PostState>(
        listener: (context, state) {
          if (state.isLoading) {
            showAppLoading(context);
          } else if (state.failure != null) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
              showAppToast(
                context,
                des: state.failure!.err,
                type: ToastificationType.error,
              );
            }
          } else if (state.detailPost != null) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
            }
          }
        },
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Chi tiết bài viết',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            visibleBottom: false,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: BlocBuilder<PostBloc, PostState>(
                builder: (context, state) {
                  if (state.detailPost != null) {
                    return Column(
                      spacing: 16.h,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6.r),
                            child: CustomCachedImage(
                              imagePath: getNetworkImage(
                                endPoint: state.detailPost!.image ?? "",
                              ),
                            ),
                          ),
                        ),
                        Text(
                          state.detailPost!.title ?? "",
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                color: TextColors.textDefaultPrimary,
                              ),
                        ),
                        Html(
                          data: state.detailPost!.content,
                          style: {
                            "p": Style(
                              fontSize: FontSize(16.sp),
                              color: TextColors.textDefaultPrimary,
                              fontWeight: FontWeight.w400,
                            ),
                          },
                        ),
                      ],
                    );
                  }
                  return Center(child: Text("Chưa có dữ liệu"));
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
