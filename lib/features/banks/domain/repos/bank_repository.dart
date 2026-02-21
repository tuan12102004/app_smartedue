import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/bank_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class BankRepository {
  Future<Either<Failure,List<BankEntity>>> getAllBanks({required int page, required int limit});
}