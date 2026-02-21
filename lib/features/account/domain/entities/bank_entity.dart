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
    this.id,
    this.code,
    this.name,
    this.bin,
    this.shortName,
    this.logo,
    this.transferSupported,
    this.lookupSupported,
    this.support,
    this.isTransfer,
    this.swiftCode,
  });
}
