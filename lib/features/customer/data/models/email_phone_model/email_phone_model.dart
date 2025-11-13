import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entites/email_phone_status_entity.dart';

part 'email_phone_model.freezed.dart';
part 'email_phone_model.g.dart';

@freezed
sealed class EmailPhoneModel with _$EmailPhoneModel {
  const factory EmailPhoneModel({
    @JsonKey(name: 'email_exists') required bool emailExists,
    @JsonKey(name: 'phone_exists') required bool phoneExists,
  }) = _EmailPhoneModel;

  factory EmailPhoneModel.fromJson(Map<String, dynamic> json) =>
      _$EmailPhoneModelFromJson(json);
}

extension EmailPhoneModelX on EmailPhoneModel {
  EmailPhoneStatusEntity get toEntity => EmailPhoneStatusEntity(
    emailExists: emailExists,
    phoneExists: phoneExists,
  );
}
