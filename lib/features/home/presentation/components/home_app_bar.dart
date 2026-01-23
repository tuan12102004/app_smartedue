import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({
    super.key,
    required this.userName,
    this.onNotificationTap,
    required this.countUnreadNoti,
  });
  final String userName;
  final VoidCallback? onNotificationTap;
  final int countUnreadNoti;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          spacing: 2.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Xin chào,',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: TextColors.textDefaultSecondary,
              ),
            ),
            Text(
              userName,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: TextColors.textBrandPrimary,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: onNotificationTap,
          child: Stack(
            children: [
              Container(
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: BackgroundColors.backgroundButtonSecondary,
                ),
                child: Icon(
                  Icons.notifications,
                  size: 22.w,
                  color: IconColors.iconButtonSecondary,
                ),
              ),
              Visibility(
                visible: countUnreadNoti > 0,
                child: Positioned(
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 2.w,
                      vertical: 1.h,
                    ),
                    decoration: BoxDecoration(
                      color: BackgroundColors.backgroundBadgeDefault,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      countUnreadNoti > 5 ? '5+' : countUnreadNoti.toString(),
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        color: TextColors.textBadgeDefault,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
