import 'package:app_smartedu_3220/features/home/data/models/statistic/variation_item/variation_item_model.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/statistic/statistic_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'statistic_model.freezed.dart';
part 'statistic_model.g.dart';

@freezed
sealed class StatisticModel with _$StatisticModel {
  factory StatisticModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? totalCustomers,
    @JsonKey(fromJson: toIntFromDynamic) required int? totalOrders,
    required List<VariationItemModel> orderStatsByVariation,
  }) = _StatisticModel;

  factory StatisticModel.fromJson(Map<String, dynamic> json) =>
      _$StatisticModelFromJson(json);
}

extension StatisticModelX on StatisticModel {
  StatisticEntity get toEntity => StatisticEntity(
    totalCustomers: totalCustomers,
    totalOrders: totalOrders,
    orderStatsByVariation: orderStatsByVariation
        .map((item) => item.toEntity)
        .toList(),
  );
}
