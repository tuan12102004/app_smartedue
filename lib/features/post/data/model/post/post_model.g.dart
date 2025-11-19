// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostModel _$PostModelFromJson(Map<String, dynamic> json) => _PostModel(
  id: toIntFromDynamic(json['id']),
  title: json['title'] as String?,
  slug: json['slug'] as String?,
  image: json['image'] as String?,
  isFeatured: toIntFromDynamic(json['is_featured']),
  excerpt: json['excerpt'] as String?,
  content: json['content'] as String?,
  postedAt: toDateTimeFromDynamic(json['posted_at']),
);

Map<String, dynamic> _$PostModelToJson(_PostModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'image': instance.image,
      'is_featured': instance.isFeatured,
      'excerpt': instance.excerpt,
      'content': instance.content,
      'posted_at': instance.postedAt?.toIso8601String(),
    };
