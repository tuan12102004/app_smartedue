import 'package:app_smartedu_3220/features/home/data/models/slider/item_slider/item_slider_model.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/slider/slider_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';

part 'slider_model.freezed.dart';
part 'slider_model.g.dart';

@freezed
sealed class SliderModel with _$SliderModel {
  factory SliderModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? name,
    required String? desc,
    required String? plainKey,
    required List<ItemSliderModel> items,
  }) = _SliderModel;

  factory SliderModel.fromJson(Map<String, dynamic> json) =>
      _$SliderModelFromJson(json);
}

extension SliderModelX on SliderModel {
  SliderEntity get toEntity => SliderEntity(
    id: id,
    name: name,
    desc: desc,
    plainKey: plainKey,
    items: items.map((i) => i.toEntity).toList(),
  );
}
