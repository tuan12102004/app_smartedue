part of 'profile_bloc.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.getDetailUser() = GetDetailUser;
  const factory ProfileEvent.changePassword({
    required String oldPass,
    required String newPass,
    required String newPassCon,
  }) = ChangePassword;
  const factory ProfileEvent.updateUser({
    required String? fullName,
    required String? email,
    required String? phone,
    required int? bankId,
    required String? bankAccountNumber,
    required String? bankAccountName,
  }) = UpdateUser;
}
