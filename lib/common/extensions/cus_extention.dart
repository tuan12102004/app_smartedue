
import '../enums/gender.dart';

extension GenderX on Gender {
  String get label {
    switch (this) {
      case Gender.male:
        return 'Nam';
      case Gender.felmale:
        return 'Nữ';
      case Gender.other:
        return 'Khác';
    }
  }

  static Gender? fromLabel(String? label) {
    switch (label?.toLowerCase()) {
      case 'nam':
        return Gender.male;
      case 'nữ':
        return Gender.felmale;
      case 'khác':
        return Gender.other;
      default:
        return null;
    }
  }
}
