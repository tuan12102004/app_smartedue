import 'commission_type_entity.dart';
import 'attribute_variation_entity.dart';

class ProductVariationEntity {
  final int? id;
  final int? promotionPrice;
  final String? image;
  final CommissionTypeEntity? commissionType;
  final int? commissionValue;
  final List<AttributeVariationEntity>? attributeVariations;

  ProductVariationEntity({
    this.id,
    this.promotionPrice,
    this.image,
    this.commissionType,
    this.commissionValue,
    this.attributeVariations,
  });
}
