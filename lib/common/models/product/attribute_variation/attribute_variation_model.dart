import 'package:app_smartedu_3220/common/entities/product/attribute_variation_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';

part 'attribute_variation_model.freezed.dart';
part 'attribute_variation_model.g.dart';

@freezed
sealed class AttributeVariationModel with _$AttributeVariationModel {
  factory AttributeVariationModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? name,
    @JsonKey(fromJson: toIntFromDynamic) required int? attributeId,
  }) = _AttributeVariationModel;

  factory AttributeVariationModel.fromJson(Map<String, dynamic> json) =>
      _$AttributeVariationModelFromJson(json);
}

extension AttributeVariationModelX on AttributeVariationModel {
  AttributeVariationEntity get toEntity =>
      AttributeVariationEntity(id: id, name: name, attributeId: attributeId);
}
