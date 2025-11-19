import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/setting_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/support_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/usecases/get_setting_general_usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/usecases/get_support_detail_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'general_state.dart';
part 'general_event.dart';
part 'general_bloc.freezed.dart';

@injectable
class GeneralBloc extends Bloc<GeneralEvent, GeneralState> {
  final GetSettingGeneralUsecase getSettingGeneralUsecase;
  final GetSupportDetailUsecase getSupportDetailUsecase;

  GeneralBloc({
    required this.getSettingGeneralUsecase,
    required this.getSupportDetailUsecase,
  }) : super(const _GeneralState()) {
    on<GetContact>(_onGetContact);
    on<GetAboutUs>(_onGetAboutUs);
    on<GetPolicy>(_onGetPolicy);
    on<GetSupport>(_onGetSupport);
  }

  void _onGetContact(GetContact event, Emitter<GeneralState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await getSettingGeneralUsecase(NoParam());

    result.fold((f) => emit(state.copyWith(isLoading: false, failure: f)), (
      settings,
    ) {
      final phone = settings.firstWhere(
        (setting) =>
            setting.settingKey != null &&
            setting.settingKey!.contains("hotline"),
      );
      final email = settings.firstWhere(
        (setting) =>
            setting.settingKey != null && setting.settingKey!.contains("email"),
      );
      emit(state.copyWith(isLoading: false, email: email, hotline: phone));
    });
  }

  void _onGetAboutUs(GetAboutUs event, Emitter<GeneralState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await getSettingGeneralUsecase(NoParam());

    result.fold((f) => emit(state.copyWith(isLoading: false, failure: f)), (
      settings,
    ) {
      final aboutUs = settings.firstWhere(
        (setting) =>
            setting.settingKey != null &&
            setting.settingKey!.contains("about_us"),
      );
      emit(state.copyWith(isLoading: false, aboutUs: aboutUs));
    });
  }

  void _onGetPolicy(GetPolicy event, Emitter<GeneralState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await getSettingGeneralUsecase(NoParam());

    result.fold((f) => emit(state.copyWith(isLoading: false, failure: f)), (
      settings,
    ) {
      final policy = settings.firstWhere(
        (setting) =>
            setting.settingKey != null &&
            setting.settingKey!.contains("policy"),
      );
      emit(state.copyWith(isLoading: false, policy: policy));
    });
  }

  void _onGetSupport(GetSupport event, Emitter<GeneralState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await getSupportDetailUsecase(event.id);

    result.fold(
      (f) => emit(state.copyWith(isLoading: false, failure: f)),
      (support) => emit(state.copyWith(isLoading: false, support: support)),
    );
  }
}
