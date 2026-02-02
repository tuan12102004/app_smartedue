part of 'auth_bloc.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState({
    @Default(false) bool isLoading,
    @Default(false) bool emailExist,
    @Default(false) bool phoneExist,
    @Default(false) bool updateTokenSuccess,
    @Default(false) bool unActiveAccount,
    String? accessToken,
    String? resultSignUp,
    String? resultForgotPass,
    Failure? failure,
  }) = _AuthState;
}