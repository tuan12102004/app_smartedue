// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commission_type_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommissionTypeModel _$CommissionTypeModelFromJson(Map<String, dynamic> json) =>
    _CommissionTypeModel(
      value: (json['value'] as num?)?.toInt(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$CommissionTypeModelToJson(
  _CommissionTypeModel instance,
) => <String, dynamic>{'value': instance.value, 'name': instance.name};
