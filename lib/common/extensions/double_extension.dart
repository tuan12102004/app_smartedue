import 'package:intl/intl.dart';

extension DoubleExtension on double {
  String toThousand([String locale = 'vi_VN']) {
    final formatter = NumberFormat.currency(
      locale: locale,
      symbol: '',
      decimalDigits: 0,
    );

    return formatter.format(this).trim();
  }
}
