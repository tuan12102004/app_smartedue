import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class NotiRepository {
  Future<Either<Failure, List<NotiEntity>>> getAllNoti({
    required int limit,
    required int page,
  });

  Future<Either<Failure, bool>> readAllNoti();

  Future<Either<Failure, NotiEntity>> getDetailNoti({
    required int id,
  });

  Future<Either<Failure, bool>> readNoti({required int id});
  
  Future<Either<Failure, bool>> deleteNoti({required int id});
}