import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../etities/province_entity.dart';
import '../etities/ward_entity.dart';

abstract interface class ProvinceAndWardRepository {
  Future<Either<Failure, List<ProvinceEntity>>> getAllProvince();

  Future<Either<Failure, List<WardEntity>>> getAllWard({
    required int provinceId,
  });
}
