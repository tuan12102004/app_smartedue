import 'package:app_smartedu_3220/common/enums/shared_prefs_key.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/services/shared_prefs_service.dart';
import 'package:app_smartedu_3220/features/auth/domain/usecase/login_usecase.dart';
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

  AuthBloc({
    required this.loginUsecase,
  }) : super(_AuthState()) {
    on<Login>(_onLogin);
  }

  void _onLogin(Login event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await loginUsecase(
      LoginParams(phone: event.phone, password: event.password),
    );

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (loginEntity) {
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
      },
    );
  }
}
