import 'package:app_smartedu_3220/common/entities/product/attribute_variation_entity.dart';
import 'package:app_smartedu_3220/common/entities/product/commission_type_entity.dart';

class VariationEntity {
  final int? id;
  final double? promotionPrice;
  final String? image;
  final CommissionTypeEntity? commissionType;
  final double? commissionValue;
  final List<AttributeVariationEntity> attributeVariations;

  VariationEntity({
    required this.id,
    required this.promotionPrice,
    required this.image,
    required this.commissionType,
    required this.commissionValue,
    required this.attributeVariations,
  });
}
