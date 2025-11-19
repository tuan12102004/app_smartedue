import 'package:app_smartedu_3220/common/entities/product/attribute_variation_entity.dart';

class AttributeEntity {
  final int? id;
  final String? name;
  final List<AttributeVariationEntity> variations;

  AttributeEntity({
    required this.id,
    required this.name,
    required this.variations,
  });
}
