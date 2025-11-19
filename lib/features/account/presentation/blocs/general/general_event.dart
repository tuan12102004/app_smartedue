part of 'general_bloc.dart';

@freezed
sealed class GeneralEvent with _$GeneralEvent {
  const factory GeneralEvent.getAboutUs() = GetAboutUs;
  const factory GeneralEvent.getContact() = GetContact;
  const factory GeneralEvent.getPolicy() = GetPolicy;
  const factory GeneralEvent.getSupport({
    required int id
  }) = GetSupport;
}