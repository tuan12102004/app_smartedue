import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_model.freezed.dart';
part 'post_model.g.dart';

@freezed
sealed class PostModel with _$PostModel {
  factory PostModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? title,
    required String? slug,
    required String? image,
    @JsonKey(fromJson: toIntFromDynamic) required int? isFeatured,
    required String? excerpt,
    required String? content,
    @JsonKey(fromJson: toDateTimeFromDynamic) required DateTime? postedAt,
  }) = _PostModel;

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelFromJson(json);
}

extension PostModelX on PostModel {
  PostEntity get toEntity => PostEntity(
    id: id,
    title: title,
    slug: slug,
    image: image,
    isFeatured: isFeatured,
    excerpt: excerpt,
    content: content,
    postedAt: postedAt,
  );
}
