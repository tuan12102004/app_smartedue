import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/catalog_entity.dart';

@freezed
class CatalogModel with _$CatalogModel {
  const factory CatalogModel({
    int? id,
    String? name,
    String? avatar,
  }) = _CatalogModel;

  factory CatalogModel.fromJson(Map<String, dynamic> json) =>
      _$CatalogModelFromJson(json);
}

extension CatalogModelX on CatalogModel {
  CatalogEntity get toEntity =>
      CatalogEntity(id: id, name: name, avatar: avatar);
}
