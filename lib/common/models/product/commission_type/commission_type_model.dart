import 'package:app_smartedu_3220/common/entities/product/commission_type_entity.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'commission_type_model.freezed.dart';
part 'commission_type_model.g.dart';

@freezed
sealed class CommissionTypeModel with _$CommissionTypeModel {
  factory CommissionTypeModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? value,
    required String? name,
  }) = _CommissionTypeModel;

  factory CommissionTypeModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionTypeModelFromJson(json);
}

extension CommissionTypeModelX on CommissionTypeModel {
  CommissionTypeEntity get toEntity =>
      CommissionTypeEntity(value: value, name: name);
}
