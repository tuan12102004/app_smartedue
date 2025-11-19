import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/auth/domain/usecase/send_otp_usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'otp_state.dart';
part 'otp_event.dart';
part 'otp_bloc.freezed.dart';

@injectable
class OtpBloc extends Bloc<OtpEvent, OtpState> {
  final SendOtpUsecase sendOtpUsecase;
  final VerifyOtpUsecase verifyOtpUsecase;

  OtpBloc({required this.sendOtpUsecase, required this.verifyOtpUsecase})
    : super(const OtpState()) {
    on<SendOtp>(_onSendOtp);
    on<VerifyOtp>(_onVerifyOtp);
  }

  void _onSendOtp(SendOtp event, Emitter<OtpState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await sendOtpUsecase(event.email);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) {
        emit(state.copyWith(isLoading: false, isSent: result, failure: null));
      },
    );
  }

  void _onVerifyOtp(VerifyOtp event, Emitter<OtpState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await verifyOtpUsecase(
      VerifyOtpParam(email: event.email, otp: event.otp),
    );

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) {
        emit(
          state.copyWith(
            isLoading: false,
            isSent: false,
            isVerified: result,
            failure: null,
          ),
        );
      },
    );
  }
}
