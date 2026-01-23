import 'package:app_smartedu_3220/features/customer/domain/entites/customer_category_entity.dart';

class CustomerEntity {
  final int? id;
  final String? avatar;
  final String? fullname;
  final String? birthday;
  final String? email;
  final String? phone;
  final String? customerType;
  final int? customerTypeChange;
  final List<CustomerCategoryEntity>? customerCategoryEntity;
  final int? provinceId;
  final String? province;
  final int? gender;
  final int? wardId;
  final String? ward;
  final int? areaId;
  final String? area;
  final int? schoolId;
  final String? school;
  final String? position;
  final String? notes;
  final String? customerRequirements;
  final String? unitCode;

  const CustomerEntity({
    required this.id,
    this.avatar,
    this.fullname,
    this.unitCode,
    this.gender,
    this.birthday,
    this.customerTypeChange,
    this.customerCategoryEntity,
    this.email,
    this.phone,
    this.customerType,
    this.provinceId,
    this.province,
    this.wardId,
    this.ward,
    this.areaId,
    this.area,
    this.schoolId,
    this.school,
    this.position,
    this.notes,
    this.customerRequirements,
  });
}
