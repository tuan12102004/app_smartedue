import 'dart:io';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/customer/data/models/customer_category/customer_category_model.dart';
import 'package:app_smartedu_3220/features/customer/data/models/email_phone_model/email_phone_model.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_category_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/email_phone_status_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/customer/data/models/customer_model/customer_model.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:dartz/dartz.dart';
import '../../domain/reps/customer_repository.dart';
import '../datasource/customer_remote_datasource.dart';

@Injectable(as: CustomerRepository)
class CustomerRepositoryIml implements CustomerRepository {
  final CustomerRemoteDatasource customerRemoteDatasource;

  CustomerRepositoryIml({required this.customerRemoteDatasource});

  @override
  Future<Either<Failure, int>> addNewCustomer({
    required String fullname,
    // required String birthday,
    // required int gender,
    required String phone,
    required String email,
    required List<int> customerCategories,
    required String unitCode,
    required int wardId,
    required int schoolId,
    required int provinceId,
    required int areaId,
    required String position,
    required String notes,
    required String customerRequirements,
    required File? avatar,
  }) async {
    try {
      final result = await customerRemoteDatasource.addNewCustomer(
        fullname: fullname,
        // birthday: birthday,
        // gender: gender,
        phone: phone,
        unitCode: unitCode,
        email: email,
        customerCategories: customerCategories,
        wardId: wardId,
        provinceId: provinceId,
        areaId: areaId,
        position: position,
        notes: notes,
        customerRequirements: customerRequirements,
        avatar: avatar,
        schoolId: schoolId,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, CustomerEntity>> getDetailCustomer({
    required int id,
  }) async {
    try {
      final res = await customerRemoteDatasource.getDetailCustomer(id: id);
      return Right(res.toEntity);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CustomerEntity>>> searchAndGetAllCustomer({
    required int page,
    required int limit,
    required int status,
    required String? query,
  }) async {
    try {
      final res = await customerRemoteDatasource.searchAndGetAllCustomer(
        page: page,
        limit: limit,
        status: status,
        query: query,
      );
      return Right(res.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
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
  }) async {
    try {
      final res = await customerRemoteDatasource.updateProfileCustomer(
        id: id,
        fullname: fullname,
        birthday: birthday,
        gender: gender,
        phone: phone,
        email: email,
        customerCategories: customerCategories,
        customerTypeChange: customerTypeChange,
        wardId: wardId,
        schoolId: schoolId,
        provinceId: provinceId,
        areaId: areaId,
        position: position,
        notes: notes,
        unitCode: unitCode,
        customerRequirements: customerRequirements,
        avatar: avatar,
      );
      return Right(res);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, EmailPhoneStatusEntity>> checkEmailPhone({
    required String? email,
    required String? phone,
    required String type,
  }) async {
    try {
      final result = await customerRemoteDatasource.checkEmailPhone(
        email,
        phone,
        type,
      );
      return Right(result.toEntity); // nếu datasource trả EmailPhoneModel
    } catch (e) {
      return Left(Failure(err: '$e'));
    }
  }

  @override
  Future<Either<Failure, CustomerEntity>> searchCustomer({
    required String phone,
  }) async {
    try {
      final res = await customerRemoteDatasource.searchCustomer(phone: phone);
      return Right(res.toEntity);
    } catch (e) {
      return Left(Failure(err: (e as ServerException).err));
    }
  }

  @override
  Future<Either<Failure, List<CustomerCategoryEntity>>>
  getCustomerCategories() async {
    try {
      final res = await customerRemoteDatasource.getCustomerCategories();
      return Right(res.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}
