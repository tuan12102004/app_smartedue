import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../order/domain/entities/attribute_variation_entity.dart';

@freezed
class AttributeVariationModel with _$AttributeVariationModel {
  const factory AttributeVariationModel({
    int? id,
    String? name,
    @JsonKey(name: 'attribute_id') int? attributeId,
  }) = _AttributeVariationModel;

  factory AttributeVariationModel.fromJson(Map<String, dynamic> json) =>
      _$AttributeVariationModelFromJson(json);
}

extension AttributeVariationModelX on AttributeVariationModel {
  AttributeVariationEntity get toEntity =>
      AttributeVariationEntity(id: id, name: name, attributeId: attributeId);
}
