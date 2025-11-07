import 'package:app_smartedu_3220/common/enums/order_status.dart';
import 'package:app_smartedu_3220/common/extensions/order_status_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: status.backgroundColor,
      ),
      child: Padding(
        padding: EdgeInsets.all(6.w),
        child: Row(
          spacing: 6.w,
          children: [
            Icon(status.icon, color: status.iconColor, size: 16.w),
            Text(
              status.label,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: status.textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
