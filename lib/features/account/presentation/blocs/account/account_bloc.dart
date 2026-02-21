import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/user_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/usecase/change_password_usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/usecase/get_detail_user_usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/usecase/update_user_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'account_event.dart';

part 'account_state.dart';

part 'account_bloc.freezed.dart';

@Injectable()
class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final UpdateUserUsecase updateUserUsecase;
  final GetDetailUserUsecase getDetailUserUsecase;
  final ChangePasswordUsecase changePasswordUsecase;

  AccountBloc({
    required this.updateUserUsecase,
    required this.getDetailUserUsecase,
    required this.changePasswordUsecase,
  }) : super(const AccountState()) {
    on<GetProfile>(_onGetProfile);
    on<UpdateProfile>(_onUpdateProfile);
    on<ChangePassword>(_onChangePassword);
  }

  void _onGetProfile(GetProfile event, Emitter<AccountState> emit) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await getDetailUserUsecase.call(NoParam());
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (profile) => emit(state.copyWith(isLoading: false, profile: profile)),
    );
  }

  void _onUpdateProfile(UpdateProfile event, Emitter<AccountState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      failure: null,
      updateSuccess: false,
    ));

    final result = await updateUserUsecase.call(
      UpdateUserParams(
        email: event.email,
        fullname: event.fullname,
        phone: event.phone,
      ),
    );

    result.fold(
          (failure) {
        emit(state.copyWith(
          isLoading: false,
          failure: failure,
        ));
      },
          (_) {
        final updatedProfile = state.profile?.copyWith(
          fullname: event.fullname ?? state.profile?.fullname,
          email: event.email ?? state.profile?.email,
          phone: event.phone ?? state.profile?.phone,
        );

        emit(state.copyWith(
          isLoading: false,
          updateSuccess: true,
          profile: updatedProfile,
        ));
      },
    );
  }

  void _onChangePassword(
    ChangePassword event,
    Emitter<AccountState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await changePasswordUsecase.call(
      ChangePasswordParams(
        newPassword: event.newPassword,
        oldPassword: event.oldPassword,
        confirmPassword: event.confirmPassword,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (success) =>
          emit(state.copyWith(isLoading: false, updateSuccess: success)),
    );
  }
}
