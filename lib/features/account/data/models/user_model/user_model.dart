import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/user_entity.dart';
import '../bank_model/bank_model.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
sealed class UserModel with _$UserModel {
  const factory UserModel({
    int? id,
    String? fullname,
    String? phone,
    String? email,
    int? gender,
    String? birthday,
    String? avatar,
    int? status,
    String? address,
    @JsonKey(name: 'created_at') String? createdAt,
    String? ward,
    String? province,
    BankModel? bank,
    @JsonKey(name: 'bank_account_name') String? bankAccountName,
    @JsonKey(name: 'bank_account_number') String? bankAccountNumber,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

extension UserModelExt on UserModel {
  UserEntity get toEntity => UserEntity(
    id: id,
    fullname: fullname,
    phone: phone,
    email: email,
    gender: gender,
    birthday: birthday,
    avatar: avatar,
    status: status,
    address: address,
    createdAt: createdAt,
    ward: ward,
    province: province,
    bank: bank?.toEntity,
    bankAccountName: bankAccountName,
    bankAccountNumber: bankAccountNumber,
  );
}
