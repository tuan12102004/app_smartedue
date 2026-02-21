import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/commission_type_entity.dart';

part 'commission_type_model.freezed.dart';
part 'commission_type_model.g.dart';

@freezed
sealed class CommissionTypeModel with _$CommissionTypeModel {
  const factory CommissionTypeModel({
    int? value,
    String? name,
  }) = _CommissionTypeModel;

  factory CommissionTypeModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionTypeModelFromJson(json);
}

extension CommissionTypeModelExt on CommissionTypeModel {
  CommissionTypeEntity get toEntity =>
      CommissionTypeEntity(value: value, name: name);
}
