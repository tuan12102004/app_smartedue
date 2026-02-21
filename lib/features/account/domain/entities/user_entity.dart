import 'bank_entity.dart';

class UserEntity {
  final int? id;
  final String? fullname;
  final String? phone;
  final String? email;
  final int? gender;
  final String? birthday;
  final String? avatar;
  final int? status;
  final String? address;
  final String? createdAt;
  final String? ward;
  final String? province;
  final BankEntity? bank;
  final String? bankAccountName;
  final String? bankAccountNumber;

  UserEntity({
    this.id,
    this.fullname,
    this.phone,
    this.email,
    this.gender,
    this.birthday,
    this.avatar,
    this.status,
    this.address,
    this.createdAt,
    this.ward,
    this.province,
    this.bank,
    this.bankAccountName,
    this.bankAccountNumber,
  });

  UserEntity copyWith({
    int? id,
    String? fullname,
    String? phone,
    String? email,
    int? gender,
    String? birthday,
    String? avatar,
    int? status,
    String? address,
    String? createdAt,
    String? ward,
    String? province,
    BankEntity? bank,
    String? bankAccountName,
    String? bankAccountNumber,
  }) {
    return UserEntity(
      id: id ?? this.id,
      fullname: fullname ?? this.fullname,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      birthday: birthday ?? this.birthday,
      avatar: avatar ?? this.avatar,
      status: status ?? this.status,
      address: address ?? this.address,
      createdAt: createdAt ?? this.createdAt,
      ward: ward ?? this.ward,
      province: province ?? this.province,
      bank: bank ?? this.bank,
      bankAccountName: bankAccountName ?? this.bankAccountName,
      bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
    );
  }
}
