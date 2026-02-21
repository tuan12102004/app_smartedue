import 'catalog_entity.dart';
import 'product_attribute_entity.dart';
import 'product_variation_entity.dart';
import 'product_image_entity.dart';

class ProductEntity {
  final int? id;
  final String? code;
  final String? name;
  final String? avatar;
  final String? desc;
  final List<CatalogEntity>? catalogs;
  final List<ProductAttributeEntity>? attributes;
  final List<ProductVariationEntity>? variations;
  final List<ProductImageEntity>? images;
  final String? createdAt;

  ProductEntity({
    this.id,
    this.code,
    this.name,
    this.avatar,
    this.desc,
    this.catalogs,
    this.attributes,
    this.variations,
    this.images,
    this.createdAt,
  });
}
