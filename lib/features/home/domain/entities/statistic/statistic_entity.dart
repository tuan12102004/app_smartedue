import 'package:app_smartedu_3220/features/home/domain/entities/statistic/variation_item_entity.dart';

class StatisticEntity {
  final int? totalCustomers;
  final int? totalOrders;
  final List<VariationItemEntity> orderStatsByVariation;

  StatisticEntity({
    required this.totalCustomers,
    required this.totalOrders,
    required this.orderStatsByVariation,
  });
}
