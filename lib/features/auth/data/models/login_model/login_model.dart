import 'package:app_smartedu_3220/features/auth/domain/entities/login_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_model.freezed.dart';
part 'login_model.g.dart';

@freezed
sealed class LoginModel with _$LoginModel {
  const factory LoginModel({required String accessToken, required String refreshToken, required int status}) = _LoginModel;
	
  factory LoginModel.fromJson(Map<String, dynamic> json) =>
			_$LoginModelFromJson(json);
}

extension LoginModelX on LoginModel {
  LoginEntity get toEntity => LoginEntity(accessToken: accessToken, refreshToken: refreshToken, status: status);
}