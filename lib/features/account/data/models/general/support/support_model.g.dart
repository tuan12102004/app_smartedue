// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupportModel _$SupportModelFromJson(Map<String, dynamic> json) =>
    _SupportModel(
      id: toIntFromDynamic(json['id']),
      title: json['title'] as String?,
      content: json['content'] as String?,
      type: json['type'] as String?,
    );

Map<String, dynamic> _$SupportModelToJson(_SupportModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
      'type': instance.type,
    };
