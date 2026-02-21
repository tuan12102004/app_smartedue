// data/models/setting_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/setting_entity.dart';

part 'setting_model.freezed.dart';
part 'setting_model.g.dart';

@freezed
sealed class SettingModel with _$SettingModel {
  const factory SettingModel({
    int? id,
    @JsonKey(name: 'setting_key') String? key,
    @JsonKey(name: 'setting_name') String? name,
    @JsonKey(name: 'plain_value') String? value,
    String? desc,
  }) = _SettingModel;

  factory SettingModel.fromJson(Map<String, dynamic> json) =>
      _$SettingModelFromJson(json);
}

extension SettingModelExt on SettingModel {
  SettingEntity get toEntity => SettingEntity(
    id: id,
    key: key,
    name: name,
    value: value,
    desc: desc,
  );
}
