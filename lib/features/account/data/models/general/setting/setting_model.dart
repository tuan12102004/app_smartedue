import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/setting_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'setting_model.freezed.dart';
part 'setting_model.g.dart';

@freezed
sealed class SettingModel with _$SettingModel {
  factory SettingModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? settingKey,
    required String? settingName,
    required String? plainValue,
    required String? desc,
  }) = _SettingModel;

  factory SettingModel.fromJson(Map<String, dynamic> json) =>
      _$SettingModelFromJson(json);
}

extension SettingModelX on SettingModel {
  SettingEntity get toEntity => SettingEntity(
    id: id,
    settingKey: settingKey,
    settingName: settingName,
    plainValue: plainValue,
    desc: desc,
  );
}
