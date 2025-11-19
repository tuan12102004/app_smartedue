import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_model.freezed.dart';
part 'catalog_model.g.dart';

@freezed
sealed class CatalogModel with _$CatalogModel {
  factory CatalogModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? name,
    required String? avatar,
  }) = _CatalogModel;

  factory CatalogModel.fromJson(Map<String, dynamic> json) =>
      _$CatalogModelFromJson(json);
}

extension CatalogModelX on CatalogModel {
  CatalogEntity get toEntity =>
      CatalogEntity(id: id, name: name, avatar: avatar);
}
