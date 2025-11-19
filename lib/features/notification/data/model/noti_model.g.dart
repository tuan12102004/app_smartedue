// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'noti_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotiModel _$NotiModelFromJson(Map<String, dynamic> json) => _NotiModel(
  id: toIntFromDynamic(json['id']),
  title: json['title'] as String?,
  message: json['message'] as String?,
  status: toIntFromDynamic(json['status']),
  createdAt: json['created_at'] as String?,
);

Map<String, dynamic> _$NotiModelToJson(_NotiModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'message': instance.message,
      'status': instance.status,
      'created_at': instance.createdAt,
    };
