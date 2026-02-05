import 'dart:io';

import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_category_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:dartz/dartz.dart';

import '../entites/email_phone_status_entity.dart';

abstract interface class CustomerRepository {
  Future<Either<Failure, List<CustomerEntity>>> searchAndGetAllCustomer({
    required int page,
    required int limit,
    required int status,
    required String? query,
  });

  Future<Either<Failure, int>> addNewCustomer({
    required String fullname,
    // required String birthday,
    // required int gender,
    required String phone,
    required String email,
    required String unitCode,
    required List<int> customerCategories,
    required int wardId,
    required int schoolId,
    required int provinceId,
    required int areaId,
    required String position,
    required String notes,
    required String customerRequirements,
    required File? avatar,
  });

  Future<Either<Failure, bool>> updateProfileCustomer({
    required int id,
    required String fullname,
    required String birthday,
    required int gender,
    required String phone,
    required String email,
    required List<int> customerCategories,
    required String customerTypeChange,
    required int wardId,
    required int schoolId,
    required int provinceId,
    required int areaId,
    required String position,
    required String notes,
    required String unitCode,
    required String customerRequirements,
    required File? avatar,
  });

  Future<Either<Failure, CustomerEntity>> getDetailCustomer({required int id});
  
  Future<Either<Failure, CustomerEntity>> searchCustomer({required String phone});

  Future<Either<Failure, EmailPhoneStatusEntity>> checkEmailPhone({
    required String? email,
    required String? phone,
    required String type,
  });

  Future<Either<Failure, List<CustomerCategoryEntity>>> getCustomerCategories();
}
