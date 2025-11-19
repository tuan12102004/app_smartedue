import 'package:app_smartedu_3220/common/models/catalog/catalog_model.dart';
import 'package:app_smartedu_3220/common/models/product/attribute/attribute_model.dart';
import 'package:app_smartedu_3220/common/models/product/image/image_model.dart';
import 'package:app_smartedu_3220/common/models/product/variation/variation_model.dart';
import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
sealed class ProductModel with _$ProductModel {
  factory ProductModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? code,
    required String? name,
    required String? avatar,
    required String? desc,
    required List<CatalogModel>? catalogs,
    required List<AttributeModel>? attributes,
    required List<VariationModel>? variations,
    required List<ImageModel>? images,
    @JsonKey(fromJson: toDateTimeFromDynamic) required DateTime? createdAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}

extension ProductModelX on ProductModel {
  ProductEntity get toEntity => ProductEntity(
    id: id,
    code: code,
    name: name,
    avatar: avatar,
    desc: desc,
    catalogs: catalogs?.map((item) => item.toEntity).toList(),
    attributes: attributes?.map((item) => item.toEntity).toList(),
    variations: variations?.map((item) => item.toEntity).toList(),
    images: images?.map((item) => item.toEntity).toList(),
    createdAt: createdAt,
  );
}
