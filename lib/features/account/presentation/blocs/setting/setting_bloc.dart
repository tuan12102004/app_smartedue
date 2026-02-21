import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/setting_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/usecase/get_all_setting_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'setting_event.dart';

part 'setting_state.dart';

part 'setting_bloc.freezed.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  final GetAllSettingUsecase getAllSettingUsecase;

  SettingBloc({required this.getAllSettingUsecase})
    : super(const SettingState()) {
    on<GetPolicy>(_onGetPolicy);
    on<GetAboutUs>(_onGetAboutUs);
    on<GetContact>(_onGetContact);
  }
  void _onGetPolicy (GetPolicy event, Emitter<SettingState> emit) async {
    emit(state.copyWith(isLoading: true,failure: null));
    final result = await getAllSettingUsecase.call(NoParam());
    result.fold(
        (failure) => emit(state.copyWith(isLoading: false,failure: failure)),
        (contact) {
          final policy = contact.firstWhere((setting) => setting.key != null && setting.key!.contains('policy'));
          emit(state.copyWith(isLoading: false, policy: policy));
        },
    );
  }
  void _onGetAboutUs (GetAboutUs event, Emitter<SettingState> emit) async {
    emit(state.copyWith(isLoading: true,failure: null));
    final result = await getAllSettingUsecase.call(NoParam());
    result.fold(
          (failure) => emit(state.copyWith(isLoading: false,failure: failure)),
          (contact) {
        final aboutUs = contact.firstWhere((setting) => setting.key != null && setting.key!.contains('about_us'));
        emit(state.copyWith(isLoading: false, aboutUs: aboutUs));
      },
    );
  }
  void _onGetContact (GetContact event, Emitter<SettingState> emit) async {
    emit(state.copyWith(isLoading: true,failure: null));
    final result = await getAllSettingUsecase.call(NoParam());
    result.fold(
          (failure) => emit(state.copyWith(isLoading: false,failure: failure)),
          (contact) {
        final phone = contact.firstWhere((setting) => setting.key != null && setting.key!.contains('hotline'));
        final email = contact.firstWhere((setting) => setting.key != null && setting.key!.contains('email'));
        emit(state.copyWith(isLoading: false, phone: phone, email: email));
      },
    );
  }
}
