import 'package:app_smartedu_3220/features/order/domain/entities/id_name_entity.dart';

class CustomerInfoEntity {
  final String? name;
  final String? phone;
  final IdNameEntity? province;
  final IdNameEntity? ward;
  final String? address;
  final IdNameEntity? school;

  CustomerInfoEntity({
    required this.name,
    required this.phone,
    required this.province,
    required this.ward,
    required this.address,
    required this.school,
  });
}
