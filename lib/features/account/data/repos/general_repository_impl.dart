import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/account/data/datasources/general_remote_datasource.dart';
import 'package:app_smartedu_3220/features/account/data/models/general/setting/setting_model.dart';
import 'package:app_smartedu_3220/features/account/data/models/general/support/support_model.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/setting_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/support_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/repos/general_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: GeneralRepository)
class GeneralRepositoryImpl implements GeneralRepository {
  final GeneralRemoteDatasource generalRemoteDatasource;

  GeneralRepositoryImpl({required this.generalRemoteDatasource});

  @override
  Future<Either<Failure, List<SettingEntity>>> getSettingGeneral() async {
    try {
      final res = await generalRemoteDatasource.getSettingGeneral();
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, List<SupportEntity>>> getSupports({
    required int limit,
    required int page,
    required String? keyword,
  }) async {
    try {
      final res = await generalRemoteDatasource.getSupports(
        limit: limit,
        page: page,
        keyword: keyword,
      );
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, SupportEntity>> getSupportDetail({
    required int id,
  }) async {
    try {
      final res = await generalRemoteDatasource.getSupportDetail(id: id);
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }
}
