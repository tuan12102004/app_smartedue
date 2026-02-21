import '../../../order/domain/entities/attribute_variation_entity.dart';

class ProductAttributeEntity {
  final int? id;
  final String? name;
  final List<AttributeVariationEntity>? variations;

  ProductAttributeEntity({
    this.id,
    this.name,
    this.variations,
  });
}
