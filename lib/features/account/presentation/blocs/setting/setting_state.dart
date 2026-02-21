part of 'setting_bloc.dart';

@freezed
sealed class SettingState with _$SettingState {
  const factory SettingState({
    @Default(false) bool isLoading,
    SettingEntity? policy,
    SettingEntity? aboutUs,
    SettingEntity? phone,
    SettingEntity? email,
    Failure? failure,
}) = _SettingState;
}
