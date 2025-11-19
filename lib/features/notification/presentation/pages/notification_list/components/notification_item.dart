import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/notification/presentation/blocs/noti/noti_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({
    super.key,
    required this.id,
    required this.title,
    required this.content,
    required this.status,
    required this.onTap,
  });
  final int id;
  final String title;
  final String content;
  final bool status;
  final void Function() onTap;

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
              // context.read<NotiBloc>().add(DeleteNoti(id: id));
              final notiBloc = context.read<NotiBloc>();
              showAppDialog(
                context,
                title: 'Bạn chắc chắn muốn xóa?',
                content: "",
                onConfirm: () => notiBloc.add(DeleteNoti(id: id)),
              );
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
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: status ? BackgroundColors.backgroundBrandTertiary : null,
          ),
          child: Row(
            spacing: 20.w,
            children: [
              Expanded(
                child: Row(
                  spacing: 8.w,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.notifications,
                      color: IconColors.iconBrandPrimary,
                      size: 32.w,
                    ),
                    Expanded(
                      child: Column(
                        spacing: 8.h,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: Theme.of(context).textTheme.bodyLarge!
                                .copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: TextColors.textDefaultPrimary,
                                ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            content,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(fontSize: 13.sp),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Center(
                child: CircleAvatar(
                  backgroundColor: status
                      ? BackgroundColors.backgroundSuccessPrimary
                      : Colors.white,
                  radius: 4.w,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
