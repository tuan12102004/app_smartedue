import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/setting_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/support_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class GeneralRepository {
  Future<Either<Failure, List<SettingEntity>>> getSettingGeneral();
  Future<Either<Failure, List<SupportEntity>>> getSupports({
    required int limit,
    required int page,
    required String? keyword
  });
  Future<Either<Failure, SupportEntity>> getSupportDetail({
    required int id,
  });
}
