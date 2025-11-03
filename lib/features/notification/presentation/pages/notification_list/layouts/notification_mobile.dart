import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/notification/presentation/pages/notification_list/components/notification_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationMobile extends StatelessWidget {
  const NotificationMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: CustomAdaptiveTapEffect(
              onPressed: () {},
              child: Icon(
                Icons.done_all_rounded,
                color: IconColors.iconNavigationBarEnabled,
                size: 22.w,
              ),
            ),
          ),
        ],
        title: Text(
          'Thông báo hệ thống',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        visibleBottom: false,
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: EdgeInsets.all(16.w),
          itemBuilder: (context, index) => NotificationItem(
            title: 'Hệ thống hoạt động trở lại',
            content:
                'Bảo trì hoàn tất. Bạn có thể tiếp tục theo dõi và giới thiệu khóa học.',
            status: index % 2 == 0,
            onTap: () {},
          ),
          separatorBuilder: (context, index) => SizedBox(height: 12.h),
          itemCount: 10,
        ),
      ),
    );
  }
}
