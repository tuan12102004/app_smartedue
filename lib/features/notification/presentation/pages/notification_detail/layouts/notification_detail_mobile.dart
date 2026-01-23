import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_cached_image.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/notification/presentation/blocs/noti/noti_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';

class NotificationDetailMobile extends StatelessWidget {
  const NotificationDetailMobile({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<NotiBloc>()..add(GetDetailNoti(id: id)),
      child: BlocListener<NotiBloc, NotiState>(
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
          } else if (state.detailNoti != null) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                print(sl<DialogObserverBloc>().state.dialogQuantity);
                context.pop();
              }
            }
          }
        },
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Chi tiết thông báo',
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
              child: BlocBuilder<NotiBloc, NotiState>(
                builder: (context, state) {
                  if (state.detailNoti != null) {
                    return Column(
                      spacing: 16.h,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomCachedImage(
                          imagePath: getNetworkImage(endPoint: ""),
                        ),
                        Text(
                          state.detailNoti!.title ?? "",
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                color: TextColors.textDefaultPrimary,
                              ),
                        ),
                        Row(
                          spacing: 2.w,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.watch_later,
                              size: 18.w,
                              color: IconColors.iconDefaultSecondary,
                            ),
                            Text(
                              DateFormat("HH:mm, dd/MM/yyyy").format(
                                (() {
                                  final createdAtStr =
                                      state.detailNoti!.createdAt;
                                  DateTime dt;
                                  try {
                                    dt = createdAtStr != null
                                        ? DateTime.parse(createdAtStr)
                                              .toUtc()
                                              .add(const Duration(hours: 7))
                                        : DateTime.now().toUtc().add(
                                            const Duration(hours: 7),
                                          );
                                  } catch (_) {
                                    dt = DateTime.now().toUtc().add(
                                      const Duration(hours: 7),
                                    );
                                  }
                                  return dt;
                                })(),
                              ),
                              style: Theme.of(context).textTheme.bodySmall!
                                  .copyWith(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w400,
                                    color: TextColors.textDefaultSecondary,
                                  ),
                            ),
                          ],
                        ),
                        Text(
                          state.detailNoti!.message ?? "",
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                fontWeight: FontWeight.w400,
                                color: TextColors.textDefaultPrimary,
                              ),
                        ),
                      ],
                    );
                  } else if (state.failure != null) {
                    return Center(
                      child: Text(
                        state.failure?.err ?? '',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    );
                  }
                  return SizedBox();
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
