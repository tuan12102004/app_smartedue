part of 'otp_bloc.dart';

@freezed
sealed class OtpEvent with _$OtpEvent {
  const factory OtpEvent.sendOtp({
    required String email,
  }) = SendOtp;

  const factory OtpEvent.verifyOtp({
    required String otp,
    required String email,
  }) = VerifyOtp;

  const factory OtpEvent.resendOtp() = ResendOtp;
}