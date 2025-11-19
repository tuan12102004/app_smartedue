import 'package:app_smartedu_3220/features/auth/domain/entities/email_phone_exist_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'email_phone_exist_model.freezed.dart';
part 'email_phone_exist_model.g.dart';

@freezed
sealed class EmailPhoneExistModel with _$EmailPhoneExistModel {
  const factory EmailPhoneExistModel({
    required bool emailExists,
    required bool phoneExists,
  }) = _EmailPhoneExistModel;

  factory EmailPhoneExistModel.fromJson(Map<String, dynamic> json) =>
      _$EmailPhoneExistModelFromJson(json);
}

extension EmailPhoneExistModelX on EmailPhoneExistModel {
  EmailPhoneExistEntity get toEntity =>
      EmailPhoneExistEntity(emailExists: emailExists, phoneExists: phoneExists);
}
