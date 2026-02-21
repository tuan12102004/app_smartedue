import '../../../../order/data/models/attribute_variation_model/attribute_variation_model.dart';
import '../../../domain/entities/product_attribute_entity.dart';

@freezed
class ProductAttributeModel with _$ProductAttributeModel {
  const factory ProductAttributeModel({
    int? id,
    String? name,
    List<AttributeVariationModel>? variations,
  }) = _ProductAttributeModel;

  factory ProductAttributeModel.fromJson(Map<String, dynamic> json) =>
      _$ProductAttributeModelFromJson(json);
}

extension ProductAttributeModelX on ProductAttributeModel {
  ProductAttributeEntity get toEntity => ProductAttributeEntity(
    id: id,
    name: name,
    variations: variations?.map((e) => e.toEntity).toList(),
  );
}
