import 'package:app_smartedu_3220/features/account/data/models/profile/bank/bank_model.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/profile_entity.dart';
import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
sealed class ProfileModel with _$ProfileModel {
  factory ProfileModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? fullname,
    required String? phone,
    required String? email,
    @JsonKey(fromJson: toIntFromDynamic) required int? gender,
    @JsonKey(fromJson: toDateTimeFromDynamic) required DateTime? birthday,
    required String? avatar,
    @JsonKey(fromJson: toIntFromDynamic) required int? status,
    required String? address,
    @JsonKey(fromJson: toDateTimeFromDynamic) required DateTime? createdAt,
    required String? ward,
    required String? province,
    required BankModel? bank,
    required String? bankAccountName,
    required String? bankAccountNumber,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);
}

extension ProfileModelX on ProfileModel {
  ProfileEntity get toEntity => ProfileEntity(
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
