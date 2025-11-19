import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/notification/data/datasource/noti_remote_datasource.dart';
import 'package:app_smartedu_3220/features/notification/data/model/noti_model.dart';
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:app_smartedu_3220/features/notification/domain/repo/noti_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: NotiRepository)
class NotiRepositoryImpl implements NotiRepository {
  final NotiRemoteDatasource notiRemoteDatasource;

  NotiRepositoryImpl({required this.notiRemoteDatasource});

  @override
  Future<Either<Failure, List<NotiEntity>>> getAllNoti({
    required int limit,
    required int page,
  }) async {
    try {
      final res = await notiRemoteDatasource.getAllNoti(
        limit: limit,
        page: page,
      );
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, bool>> readAllNoti() async {
    try {
      final res = await notiRemoteDatasource.readAllNoti();
      return Right(res);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, NotiEntity>> getDetailNoti({required int id}) async {
    try {
      final res = await notiRemoteDatasource.getNotiDetail(id: id);
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, bool>> readNoti({required int id}) async {
    try {
      final res = await notiRemoteDatasource.readNoti(id: id);
      return Right(res);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteNoti({required int id}) async {
    try {
      final res = await notiRemoteDatasource.deleteNoti(id: id);
      return Right(res);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }
}
