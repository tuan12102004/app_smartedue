extension StringExtension on String {
  double parseMoney() {
    return double.tryParse(replaceAll(RegExp(r'\D'), '')) ?? 0;
  }
}
