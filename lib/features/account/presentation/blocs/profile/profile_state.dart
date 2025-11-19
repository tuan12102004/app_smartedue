part of 'profile_bloc.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(false) bool isLoading,
    ProfileEntity? profileEntity,
    @Default(false) bool resultChangePass,
    @Default(false) bool resultUpdateUser,
    Failure? failure,
  }) = _ProfileState;
}