import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/slider/item_slider_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_slider_model.freezed.dart';
part 'item_slider_model.g.dart';

@freezed
sealed class ItemSliderModel with _$ItemSliderModel {
  factory ItemSliderModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? title,
    required String? link,
    @JsonKey(fromJson: toIntFromDynamic) required int? position,
    required String? image,
    required String? mobileImage,
  }) = _ItemSliderModel;

  factory ItemSliderModel.fromJson(Map<String, dynamic> json) =>
      _$ItemSliderModelFromJson(json);
}

extension ItemSliderModelX on ItemSliderModel {
  ItemSliderEntity get toEntity => ItemSliderEntity(
    id: id,
    title: title,
    link: link,
    position: position,
    image: image,
    mobileImage: mobileImage,
  );
}
