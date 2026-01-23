import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/statistic/variation_item_entity.dart';
import 'package:app_smartedu_3220/features/home/presentation/blocs/home/home_bloc.dart';
import 'package:app_smartedu_3220/features/home/presentation/components/statistic_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class HomeStatisticsSection extends StatelessWidget {
  const HomeStatisticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final statistic = context.read<HomeBloc>().state.statistic;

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
          spacing: 12.w,
          children: [
            StatisticCard(
              title:
                  '${statistic != null ? statistic.totalCustomers : 0} Khách',
              subTitle: 'Do tôi phụ trách',
            ),
            StatisticCard(
              title:
                  '${statistic != null ? statistic.totalOrders : 0} Đơn hàng',
              subTitle: 'Thành công',
            ),
          ],
        ),

        Row(
          spacing: 12.w,
          children: [
            StatisticCard(
              title: NumberFormat.currency(locale: 'vi_VN', symbol: 'VNĐ')
                  .format(
                    statistic != null &&
                            statistic.orderStatsByVariation.isNotEmpty
                        ? statistic.orderStatsByVariation
                              .firstWhere(
                                (item) => item.variationName != null
                                    ? item.variationName!.contains(
                                        'Triển khai mới',
                                      )
                                    : false,
                                orElse: () => VariationItemEntity(
                                  variationId: 0,
                                  variationName: "",
                                  totalOrders: 0,
                                  totalAmount: 0,
                                ),
                              )
                              .totalAmount
                        : 0,
                  ),
              subTitle: 'Thu từ đơn mới',
            ),
            StatisticCard(
              title: NumberFormat.currency(locale: 'vi_VN', symbol: 'VNĐ')
                  .format(
                    statistic != null &&
                            statistic.orderStatsByVariation.isNotEmpty
                        ? statistic.orderStatsByVariation
                              .firstWhere(
                                (item) => item.variationName != null
                                    ? item.variationName!.contains('Gia hạn')
                                    : false,
                                orElse: () => VariationItemEntity(
                                  variationId: 0,
                                  variationName: "",
                                  totalOrders: 0,
                                  totalAmount: 0,
                                ),
                              )
                              .totalAmount
                        : 0,
                  ),
              subTitle: 'Thu từ đơn gia hạn',
            ),
          ],
        ),
      ],
    );
  }
}
