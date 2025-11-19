part of 'general_bloc.dart';

@freezed
sealed class GeneralState with _$GeneralState {
  const factory GeneralState({
    @Default(false) bool isLoading,
    SettingEntity? hotline,
    SettingEntity? email,
    SettingEntity? aboutUs,
    SettingEntity? policy,
    SupportEntity? support,
    Failure? failure,
  }) = _GeneralState;
}