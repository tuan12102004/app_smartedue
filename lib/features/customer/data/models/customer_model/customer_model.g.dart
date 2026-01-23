// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerModel _$CustomerModelFromJson(Map<String, dynamic> json) =>
    _CustomerModel(
      id: toIntFromDynamic(json['id']),
      avatar: json['avatar'] as String?,
      fullname: json['fullname'] as String?,
      birthday: json['birthday'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      gender: (json['gender'] as num?)?.toInt(),
      provinceId: (json['province_id'] as num?)?.toInt(),
      province: json['province'] as String?,
      wardId: (json['ward_id'] as num?)?.toInt(),
      ward: json['ward'] as String?,
      customerType: json['address'] as String?,
      customerCategory: (json['customer_type'] as List<dynamic>?)
          ?.map(
            (e) => CustomerCategoryModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      areaId: (json['area_id'] as num?)?.toInt(),
      unitCode: json['unit_code'] as String?,
      area: json['area'] as String?,
      schoolId: (json['school_id'] as num?)?.toInt(),
      school: json['school'] as String?,
      position: json['position'] as String?,
      notes: json['notes'] as String?,
      customerRequirements: json['customer_requirements'] as String?,
    );

Map<String, dynamic> _$CustomerModelToJson(_CustomerModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'avatar': instance.avatar,
      'fullname': instance.fullname,
      'birthday': instance.birthday,
      'email': instance.email,
      'phone': instance.phone,
      'gender': instance.gender,
      'province_id': instance.provinceId,
      'province': instance.province,
      'ward_id': instance.wardId,
      'ward': instance.ward,
      'address': instance.customerType,
      'customer_type': instance.customerCategory,
      'area_id': instance.areaId,
      'unit_code': instance.unitCode,
      'area': instance.area,
      'school_id': instance.schoolId,
      'school': instance.school,
      'position': instance.position,
      'notes': instance.notes,
      'customer_requirements': instance.customerRequirements,
    };
