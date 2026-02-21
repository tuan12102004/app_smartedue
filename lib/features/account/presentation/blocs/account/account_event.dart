part of 'account_bloc.dart';

@freezed
class AccountEvent with _$AccountEvent {
  const factory AccountEvent.getProfile() = GetProfile;

  const factory AccountEvent.updateProfile({
    required String? fullname,
    required String? email,
    required String? phone,
  }) = UpdateProfile;

  const factory AccountEvent.changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) = ChangePassword;
}
