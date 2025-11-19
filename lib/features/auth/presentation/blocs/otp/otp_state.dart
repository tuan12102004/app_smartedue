part of 'otp_bloc.dart';

@freezed
sealed class OtpState with _$OtpState {
  const factory OtpState({
    @Default(false) bool isLoading,
    Failure? failure,
    @Default(false) bool isSent,
    @Default(false) bool isVerified,
    String? type,
  }) = _OtpState;
}