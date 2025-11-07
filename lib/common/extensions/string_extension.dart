extension StringExtension on String {
  int parseMoney() {
    return int.tryParse(replaceAll(RegExp(r'\D'), '')) ?? 0;
  }
}
