import 'package:app_smartedu_3220/features/account/domain/entities/profile/bank_entity.dart';

class ProfileEntity {
  final int? id;
  final String? fullname;
  final String? phone;
  final String? email;
  final int? gender;
  final DateTime? birthday;
  final String? avatar;
  final int? status;
  final String? address;
  final DateTime? createdAt;
  final String? ward;
  final String? province;
  final BankEntity? bank;
  final String? bankAccountName;
  final String? bankAccountNumber;

  ProfileEntity({
    required this.id,
    required this.fullname,
    required this.phone,
    required this.email,
    required this.gender,
    required this.birthday,
    required this.avatar,
    required this.status,
    required this.address,
    required this.createdAt,
    required this.ward,
    required this.province,
    required this.bank,
    required this.bankAccountName,
    required this.bankAccountNumber,
  });
}
