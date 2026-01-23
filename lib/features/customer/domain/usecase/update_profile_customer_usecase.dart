import 'dart:io';

import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../reps/customer_repository.dart';

class UpdateProfileCustomerParams {
  final int id;
  final String fullname;
  final String birthday;
  final int gender;
  final String phone;
  final String email;
  final List<int> customerCategories;
  final String customerTypeChange;
  final int wardId;
  final int schoolId;
  final int provinceId;
  final int areaId;
  final String position;
  final String notes;
  final String unitCode;
  final String customerRequirements;
  final File? avatar;

  const UpdateProfileCustomerParams({
    required this.id,
    required this.fullname,
    required this.birthday,
    required this.gender,
    required this.phone,
    required this.email,
    required this.customerCategories,
    required this.customerTypeChange,
    required this.schoolId,
    required this.wardId,
    required this.provinceId,
    required this.areaId,
    required this.position,
    required this.notes,
    required this.unitCode,
    required this.customerRequirements,
    required this.avatar,
  });
}

@injectable
class UpdateProfileCustomerUsecase
    implements Usecase<bool, UpdateProfileCustomerParams> {
  final CustomerRepository customerRepository;

  UpdateProfileCustomerUsecase({required this.customerRepository});

  @override
  Future<Either<Failure, bool>> call(UpdateProfileCustomerParams param) async {
    return await customerRepository.updateProfileCustomer(
      fullname: param.fullname,
      birthday: param.birthday,
      gender: param.gender,
      phone: param.phone,
      email: param.email,
      schoolId: param.schoolId,
      customerCategories: param.customerCategories,
      customerTypeChange: param.customerTypeChange,
      wardId: param.wardId,
      provinceId: param.provinceId,
      areaId: param.areaId,
      position: param.position,
      notes: param.notes,
      unitCode: param.unitCode,
      customerRequirements: param.customerRequirements,
      avatar: param.avatar,
      id: param.id,
    );
  }
}
