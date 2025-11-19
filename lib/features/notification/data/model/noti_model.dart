import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'noti_model.freezed.dart';
part 'noti_model.g.dart';

@freezed
sealed class NotiModel with _$NotiModel {
  factory NotiModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? title,
    required String? message,
    @JsonKey(fromJson: toIntFromDynamic) required int? status,
    required String? createdAt,
  }) = _NotiModel;

  factory NotiModel.fromJson(Map<String, dynamic> json) =>
      _$NotiModelFromJson(json);
}

extension NotiModelX on NotiModel {
  NotiEntity get toEntity => NotiEntity(
    id: id,
    title: title,
    message: message,
    status: status,
    createdAt: createdAt,
  );
}
