import 'package:app_smartedu_3220/common/entities/product/variation_entity.dart';
import 'package:app_smartedu_3220/common/models/product/attribute_variation/attribute_variation_model.dart';
import 'package:app_smartedu_3220/common/models/product/commission_type/commission_type_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';

part 'variation_model.freezed.dart';
part 'variation_model.g.dart';

@freezed
sealed class VariationModel with _$VariationModel {
  factory VariationModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    @JsonKey(fromJson: toDoubleFromDynamic) required double? promotionPrice,
    required String? image,
    required CommissionTypeModel? commissionType,
    @JsonKey(fromJson: toDoubleFromDynamic) required double? commissionValue,
    required List<AttributeVariationModel> attributeVariations,
  }) = _VariationModel;

  factory VariationModel.fromJson(Map<String, dynamic> json) =>
      _$VariationModelFromJson(json);
}

extension VariationModelX on VariationModel {
  VariationEntity get toEntity => VariationEntity(
    id: id,
    promotionPrice: promotionPrice,
    image: image,
    commissionType: commissionType?.toEntity,
    commissionValue: commissionValue,
    attributeVariations: attributeVariations
        .map((item) => item.toEntity)
        .toList(),
  );
}
