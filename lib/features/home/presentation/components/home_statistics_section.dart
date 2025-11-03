import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/statistic_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeStatisticsSection extends StatelessWidget {
  const HomeStatisticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Thống kê cá nhân',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            fontSize: 17.sp,
            fontWeight: FontWeight.w600,
            color: TextColors.textDefaultPrimary,
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            StatisticCard(title: '99 Khách', subTitle: 'Do tôi phụ trách'),
            StatisticCard(title: '30.000 Đơn hàng', subTitle: 'Thành công'),
          ],
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            StatisticCard(
              title: '999.000.000.000đ',
              subTitle: 'Thu từ đơn mới',
            ),
            StatisticCard(
              title: '999.000.000.000đ',
              subTitle: 'Thu từ đơn gia hạn',
            ),
          ],
        ),
      ],
    );
  }
}
