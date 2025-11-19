import 'package:app_smartedu_3220/common/entities/product/image_entity.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_model.freezed.dart';
part 'image_model.g.dart';

@freezed
sealed class ImageModel with _$ImageModel {
  factory ImageModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? image,
  }) = _ImageModel;

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);
}

extension ImageModelX on ImageModel {
  ImageEntity get toEntity => ImageEntity(id: id, image: image);
}
