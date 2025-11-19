import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/profile_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/usecases/change_password_usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/usecases/get_detail_user_usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/usecases/update_user_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'profile_state.dart';
part 'profile_event.dart';
part 'profile_bloc.freezed.dart';

@lazySingleton
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetDetailUserUsecase getDetailUserUsecase;
  final ChangePasswordUsecase changePasswordUsecase;
  final UpdateUserUsecase updateUserUsecase;

  ProfileBloc({
    required this.getDetailUserUsecase,
    required this.changePasswordUsecase,
    required this.updateUserUsecase,
  }) : super(const _ProfileState()) {
    on<GetDetailUser>(_onGetDetailUser);
    on<ChangePassword>(_onChangePassword);
    on<UpdateUser>(_onUpdateUser);
  }

  void _onGetDetailUser(GetDetailUser event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await getDetailUserUsecase(NoParam());

    result.fold(
      (f) => emit(state.copyWith(isLoading: false, failure: f)),
      (profile) => emit(
        state.copyWith(
          isLoading: false,
          profileEntity: profile,
          resultUpdateUser: false,
          resultChangePass: false,
        ),
      ),
    );
  }

  void _onChangePassword(
    ChangePassword event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await changePasswordUsecase(
      ChangePasswordParam(
        oldPass: event.oldPass,
        newPass: event.newPass,
        newPassCon: event.newPassCon,
      ),
    );

    result.fold(
      (f) => emit(state.copyWith(isLoading: false, failure: f)),
      (result) =>
          emit(state.copyWith(isLoading: false, resultChangePass: result)),
    );
  }

  void _onUpdateUser(UpdateUser event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await updateUserUsecase(
      UpdateUserParam(
        fullName: event.fullName,
        email: event.email,
        phone: event.phone,
        bankId: event.bankId,
        bankAccountName: event.bankAccountName,
        bankAccountNumber: event.bankAccountNumber,
      ),
    );

    result.fold(
      (f) => emit(state.copyWith(isLoading: false, failure: f)),
      (result) =>
          emit(state.copyWith(isLoading: false, resultUpdateUser: result)),
    );
  }
}
