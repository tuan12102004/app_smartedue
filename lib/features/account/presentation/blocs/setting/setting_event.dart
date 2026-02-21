part of 'setting_bloc.dart';

@freezed
class SettingEvent with _$SettingEvent {
  const factory SettingEvent.getPolicy() = GetPolicy;
  const factory SettingEvent.getAboutUs() = GetAboutUs;
  const factory SettingEvent.getContact() = GetContact;
}
