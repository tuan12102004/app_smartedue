import 'package:app_smartedu_3220/common/entities/product/attribute_entity.dart';
import 'package:app_smartedu_3220/common/models/product/attribute_variation/attribute_variation_model.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'attribute_model.freezed.dart';
part 'attribute_model.g.dart';

@freezed
sealed class AttributeModel with _$AttributeModel {
  factory AttributeModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? name,
    required List<AttributeVariationModel> variations,
  }) = _AttributeModel;

  factory AttributeModel.fromJson(Map<String, dynamic> json) =>
      _$AttributeModelFromJson(json);
}

extension AttributeModelX on AttributeModel {
  AttributeEntity get toEntity => AttributeEntity(
    id: id,
    name: name,
    variations: variations.map((item) => item.toEntity).toList(),
  );
}
