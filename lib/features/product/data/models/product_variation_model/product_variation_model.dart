import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/product_variation_entity.dart';

@freezed
class ProductVariationModel with _$ProductVariationModel {
  const factory ProductVariationModel({
    int? id,
    @JsonKey(name: 'promotion_price') int? promotionPrice,
    String? image,
    @JsonKey(name: 'commission_type') CommissionTypeModel? commissionType,
    @JsonKey(name: 'commission_value') int? commissionValue,
    @JsonKey(name: 'attribute_variations')
    List<AttributeVariationModel>? attributeVariations,
  }) = _ProductVariationModel;

  factory ProductVariationModel.fromJson(Map<String, dynamic> json) =>
      _$ProductVariationModelFromJson(json);
}

extension ProductVariationModelX on ProductVariationModel {
  ProductVariationEntity get toEntity => ProductVariationEntity(
    id: id,
    promotionPrice: promotionPrice,
    image: image,
    commissionType: commissionType?.toEntity,
    commissionValue: commissionValue,
    attributeVariations:
    attributeVariations?.map((e) => e.toEntity).toList(),
  );
}
