part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.login({
    required String phone,
    required String password,
  }) = Login;

  const factory AuthEvent.checkEmailPhoneExist({
    required String phone,
    required String email,
  }) = CheckEmailPhoneExist;

  const factory AuthEvent.signUp({
    required String email,
    required String password,
    required String passwordConfirm,
    required String fullname,
    required String phone,
    // required String birthday,
    // required int gender,
  }) = SignUp;

  const factory AuthEvent.forgotPass({
    required String email,
    required String password,
    required String passwordConfirm,
  }) = ForgotPass;

  const factory AuthEvent.updateDeviceToken() = UpdateDeviceToken;
}