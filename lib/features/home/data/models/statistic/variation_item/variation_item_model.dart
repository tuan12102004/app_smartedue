import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/statistic/variation_item_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'variation_item_model.freezed.dart';
part 'variation_item_model.g.dart';

@freezed
sealed class VariationItemModel with _$VariationItemModel {
  factory VariationItemModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? variationId,
    required String? variationName,
    @JsonKey(fromJson: toIntFromDynamic) required int? totalOrders,
    @JsonKey(fromJson: toIntFromDynamic) required int? totalAmount,
  }) = _VariationItemModel;

  factory VariationItemModel.fromJson(Map<String, dynamic> json) =>
      _$VariationItemModelFromJson(json);
}

extension VariationItemModelX on VariationItemModel {
  VariationItemEntity get toEntity => VariationItemEntity(
    variationId: variationId,
    variationName: variationName,
    totalOrders: totalOrders,
    totalAmount: totalAmount,
  );
}