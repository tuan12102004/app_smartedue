// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistic_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatisticModel _$StatisticModelFromJson(Map<String, dynamic> json) =>
    _StatisticModel(
      totalCustomers: toIntFromDynamic(json['total_customers']),
      totalOrders: toIntFromDynamic(json['total_orders']),
      orderStatsByVariation: (json['order_stats_by_variation'] as List<dynamic>)
          .map((e) => VariationItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StatisticModelToJson(_StatisticModel instance) =>
    <String, dynamic>{
      'total_customers': instance.totalCustomers,
      'total_orders': instance.totalOrders,
      'order_stats_by_variation': instance.orderStatsByVariation,
    };
