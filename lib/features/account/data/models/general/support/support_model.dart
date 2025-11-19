import 'package:app_smartedu_3220/features/account/domain/entities/general/support_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';

part 'support_model.freezed.dart';
part 'support_model.g.dart';

@freezed
sealed class SupportModel with _$SupportModel {
  factory SupportModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? title,
    required String? content,
    required String? type,
  }) = _SupportModel;

  factory SupportModel.fromJson(Map<String, dynamic> json) =>
      _$SupportModelFromJson(json);
}

extension SupportModelX on SupportModel {
  SupportEntity get toEntity =>
      SupportEntity(id: id, title: title, content: content, type: type);
}
