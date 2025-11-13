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

  int get value {
    switch (this) {
      case Gender.male:
        return 1;
      case Gender.felmale:
        return 2;
      case Gender.other:
        return 3;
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

  static Gender? fromValue(int? value) {
    switch (value) {
      case 1:
        return Gender.male;
      case 2:
        return Gender.felmale;
      case 3:
        return Gender.other;
      default:
        return null;
    }
  }
}
