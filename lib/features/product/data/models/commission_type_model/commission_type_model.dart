import 'package:freezed_annotation/freezed_annotation.dart';

@freezed
class CommissionTypeModel with _$CommissionTypeModel {
  const factory CommissionTypeModel({
    int? value,
    String? name,
  }) = _CommissionTypeModel;

  factory CommissionTypeModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionTypeModelFromJson(json);
}

extension CommissionTypeModelX on CommissionTypeModel {
  CommissionTypeEntity get toEntity =>
      CommissionTypeEntity(value: value, name: name);
}
