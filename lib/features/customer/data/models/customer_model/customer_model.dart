import 'package:app_smartedu_3220/features/customer/data/models/customer_category/customer_category_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../core/utils/converter.dart';
import '../../../domain/entites/customer_entity.dart';

part 'customer_model.freezed.dart';

part 'customer_model.g.dart';

@freezed
sealed class CustomerModel with _$CustomerModel {
  const factory CustomerModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    String? avatar,
    String? fullname,
    String? birthday,
    String? email,
    String? phone,
    int? gender,
    @JsonKey(name: 'province_id') int? provinceId,
    String? province,
    @JsonKey(name: 'ward_id') int? wardId,
    String? ward,
    @JsonKey(name: 'address') String? customerType,
    // @JsonKey(name: 'customer_type') String? customerTypeChange,
    @JsonKey(name: 'customer_type')
    List<CustomerCategoryModel>? customerCategory,
    @JsonKey(name: 'area_id') int? areaId,
    @JsonKey(name: 'unit_code') String? unitCode,
    String? area,
    @JsonKey(name: 'school_id') int? schoolId,
    String? school,
    String? position,
    String? notes,
    @JsonKey(name: 'customer_requirements') String? customerRequirements,
  }) = _CustomerModel;

  factory CustomerModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerModelFromJson(json);
}

extension CustomerModelX on CustomerModel {
  CustomerEntity get toEntity => CustomerEntity(
    id: id ?? 0,
    avatar: avatar,
    fullname: fullname,
    birthday: birthday,
    email: email,
    gender: gender,
    unitCode: unitCode,
    phone: phone,
    customerType: customerType,
    customerCategoryEntity: customerCategory
        ?.map((item) => item.toEntity)
        .toList(),
    provinceId: provinceId,
    province: province,
    wardId: wardId,
    ward: ward,
    areaId: areaId,
    area: area,
    schoolId: schoolId,
    school: school,
    position: position,
    notes: notes,
    customerRequirements: customerRequirements,
  );
}
