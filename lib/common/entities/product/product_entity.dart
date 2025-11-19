import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart';
import 'package:app_smartedu_3220/common/entities/product/attribute_entity.dart';
import 'package:app_smartedu_3220/common/entities/product/image_entity.dart';
import 'package:app_smartedu_3220/common/entities/product/variation_entity.dart';

class ProductEntity {
  final int? id;
  final String? code;
  final String? name;
  final String? avatar;
  final String? desc;
  final List<CatalogEntity>? catalogs;
  final List<AttributeEntity>? attributes;
  final List<VariationEntity>? variations;
  final List<ImageEntity>? images;
  final DateTime? createdAt;

  ProductEntity({
    required this.id,
    required this.code,
    required this.name,
    required this.avatar,
    required this.desc,
    required this.catalogs,
    required this.attributes,
    required this.variations,
    required this.images,
    required this.createdAt,
  });
}
