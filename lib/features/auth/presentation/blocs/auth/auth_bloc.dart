import 'package:app_smartedu_3220/common/enums/shared_prefs_key.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/services/shared_prefs_service.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/usecase/check_email_phone_exist_usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/usecase/forgot_pass_usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/usecase/login_usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/usecase/sign_up_usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/usecase/update_device_token_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'auth_state.dart';
part 'auth_event.dart';
part 'auth_bloc.freezed.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUsecase;
  final CheckEmailPhoneExistUsecase checkEmailPhoneExistUsecase;
  final SignUpUsecase signUpUsecase;
  final ForgotPassUsecase forgotPassUsecase;
  final UpdateDeviceTokenUsecase updateDeviceTokenUsecase;

  AuthBloc({
    required this.loginUsecase,
    required this.checkEmailPhoneExistUsecase,
    required this.signUpUsecase,
    required this.forgotPassUsecase,
    required this.updateDeviceTokenUsecase,
  }) : super(_AuthState()) {
    on<Login>(_onLogin);
    on<CheckEmailPhoneExist>(_onCheckEmailPhoneExist);
    on<SignUp>(_onSignUp);
    on<ForgotPass>(_onForgotPass);
    on<UpdateDeviceToken>(_onUpdateDeviceToken);
  }

  void _onLogin(Login event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true, unActiveAccount: false));

    final result = await loginUsecase(
      LoginParams(phone: event.phone, password: event.password),
    );

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (loginEntity) {
        if (loginEntity.status == 3) {
          sl<SharedPrefsService>().saveString(
            SharedPrefsKey.accessToken,
            loginEntity.accessToken,
          );
          emit(
            state.copyWith(
              isLoading: false,
              accessToken: loginEntity.accessToken,
              failure: null,
            ),
          );
        } else {
          emit(
            state.copyWith(
              isLoading: false,
              accessToken: null,
              unActiveAccount: true,
              failure: Failure(err: "Vui lòng chờ admin xác nhận tài khoản."),
            ),
          );
        }
      },
    );
  }

  void _onCheckEmailPhoneExist(
    CheckEmailPhoneExist event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await checkEmailPhoneExistUsecase(
      CheckEmailPhoneParams(phone: event.phone, email: event.email),
    );

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) {
        emit(
          state.copyWith(
            isLoading: false,
            emailExist: result.emailExists,
            phoneExist: result.phoneExists,
            failure: null,
          ),
        );
      },
    );
  }

  void _onSignUp(SignUp event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await signUpUsecase(
      SignUpParam(
        email: event.email,
        password: event.password,
        passwordConfirm: event.passwordConfirm,
        fullname: event.fullname,
        phone: event.phone,
        // birthday: event.birthday,
        // gender: event.gender,
      ),
    );

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) => emit(state.copyWith(isLoading: false, resultSignUp: result)),
    );
  }

  void _onForgotPass(ForgotPass event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await forgotPassUsecase(
      ForgotPassParam(
        email: event.email,
        password: event.password,
        passwordConfirm: event.passwordConfirm,
      ),
    );

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) =>
          emit(state.copyWith(isLoading: false, resultForgotPass: result)),
    );
  }

  void _onUpdateDeviceToken(
    UpdateDeviceToken event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await updateDeviceTokenUsecase(NoParam());

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) =>
          emit(state.copyWith(isLoading: false, updateTokenSuccess: result)),
    );
  }
}
