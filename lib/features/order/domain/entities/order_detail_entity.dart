import 'package:app_smartedu_3220/common/entities/product/attribute_variation_entity.dart';
import 'package:app_smartedu_3220/common/entities/product/commission_type_entity.dart';

class OrderDetailEntity {
  final int? id;
  final int? productId;
  final String? name;
  final double? price;
  final String? image;
  final int? qty;
  final String? desc;
  final double? commissionValue;
  final double? commissionAmount;
  final CommissionTypeEntity? commissionType;
  final List<AttributeVariationEntity>? attributeVariations;

  OrderDetailEntity({
    required this.id,
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    required this.qty,
    required this.desc,
    required this.commissionValue,
    required this.commissionAmount,
    required this.commissionType,
    required this.attributeVariations,
  });
}
