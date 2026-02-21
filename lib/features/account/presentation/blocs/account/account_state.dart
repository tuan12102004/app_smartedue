part of 'account_bloc.dart';

@freezed
sealed class AccountState with _$AccountState {
  const factory AccountState({
    @Default(false) bool isLoading,
    Failure? failure,
    @Default(false) bool updateSuccess,
    UserEntity? profile,
  }) = _Initial;
}
