class BankEntity {
  final int? id;
  final String? code;
  final String? name;
  final String? bin;
  final String? shortName;
  final String? logo;
  final int? transferSupported;
  final int? lookupSupported;
  final int? support;
  final int? isTransfer;
  final String? swiftCode;

  BankEntity({
    required this.id,
    required this.code,
    required this.name,
    required this.bin,
    required this.shortName,
    required this.logo,
    required this.transferSupported,
    required this.lookupSupported,
    required this.support,
    required this.isTransfer,
    required this.swiftCode,
  });
}
