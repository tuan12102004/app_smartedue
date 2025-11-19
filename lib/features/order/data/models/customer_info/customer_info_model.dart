import 'package:app_smartedu_3220/features/order/data/models/id_name/id_name_model.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/customer_info_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_info_model.freezed.dart';
part 'customer_info_model.g.dart';

@freezed
sealed class CustomerInfoModel with _$CustomerInfoModel {
  factory CustomerInfoModel({
    required String? name,
    required String? phone,
    required IdNameModel? province,
    required IdNameModel? ward,
    required String? address,
    required IdNameModel? school,
  }) = _CustomerInfoModel;

  factory CustomerInfoModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerInfoModelFromJson(json);
}

extension CustomerInfoModelX on CustomerInfoModel {
  CustomerInfoEntity get toEntity => CustomerInfoEntity(
    name: name,
    phone: phone,
    province: province?.toEntity,
    ward: ward?.toEntity,
    address: address,
    school: school?.toEntity,
  );
}
