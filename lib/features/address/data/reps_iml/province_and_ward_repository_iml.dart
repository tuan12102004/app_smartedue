import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/address/data/models/province_model/province_model.dart';
import 'package:app_smartedu_3220/features/address/data/models/ward_model/ward_model.dart';
import 'package:app_smartedu_3220/features/address/domain/etities/province_entity.dart';
import 'package:app_smartedu_3220/features/address/domain/etities/ward_entity.dart';
import 'package:dartz/dartz.dart';
import '../../domain/reps/province_and_ward_repository.dart';
import '../datasouce/province_and_ward_remote_datasource.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProvinceAndWardRepository)
class ProvinceAndWardRepositoryIml implements ProvinceAndWardRepository {
  final ProvinceAndWardRemoteDatasource provinceAndWardRemoteDatasource;

  ProvinceAndWardRepositoryIml({required this.provinceAndWardRemoteDatasource});

  @override
  Future<Either<Failure, List<ProvinceEntity>>> getAllProvince() async {
    try {
      final res = await provinceAndWardRemoteDatasource.getAllProvince();
      return Right(res.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WardEntity>>> getAllWard({
    required int provinceId,
  }) async {
    try {
      final res = await provinceAndWardRemoteDatasource.getAllWard(
        provinceId: provinceId,
      );
      return Right(res.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}
