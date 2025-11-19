class SettingEntity {
  final int? id;
  final String? settingKey;
  final String? settingName;
  final String? plainValue;
  final String? desc;

  SettingEntity({
    required this.id,
    required this.settingKey,
    required this.settingName,
    required this.plainValue,
    required this.desc,
  });
}
