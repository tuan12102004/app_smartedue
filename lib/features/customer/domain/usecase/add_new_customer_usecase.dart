import 'dart:io';

import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../reps/customer_repository.dart';

class AddNewCustomerParam {
  final String fullname;
  final String birthday;
  final int gender;
  final String phone;
  final String email;
  final String customerType;
  final String unitCode;
  final int wardId;
  final int schoolId;
  final int provinceId;
  final int areaId;
  final String position;
  final String notes;
  final String customerRequirements;
  final File avatar;

  const AddNewCustomerParam({
    required this.fullname,
    required this.birthday,
    required this.gender,
    required this.unitCode,
    required this.phone,
    required this.email,
    required this.customerType,
    required this.wardId,
    required this.schoolId,
    required this.provinceId,
    required this.areaId,
    required this.position,
    required this.notes,
    required this.customerRequirements,
    required this.avatar,
  });
}

@injectable
class AddNewCustomerUsecase implements Usecase<bool, AddNewCustomerParam> {
  final CustomerRepository customerRepository;

  AddNewCustomerUsecase({required this.customerRepository});

  @override
  Future<Either<Failure, bool>> call(AddNewCustomerParam param) async {
    return await customerRepository.addNewCustomer(
      fullname: param.fullname,
      birthday: param.birthday,
      gender: param.gender,
      unitCode: param.unitCode,
      phone: param.phone,
      email: param.email,
      customerType: param.customerType,
      wardId: param.wardId,
      provinceId: param.provinceId,
      areaId: param.areaId,
      position: param.position,
      notes: param.notes,
      customerRequirements: param.customerRequirements,
      avatar: param.avatar,
      schoolId: param.schoolId,
    );
  }
}
