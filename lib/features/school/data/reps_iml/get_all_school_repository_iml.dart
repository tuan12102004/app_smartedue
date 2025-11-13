import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/school/data/models/school_model.dart';

import 'package:app_smartedu_3220/features/school/domain/entities/school_entity.dart';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../domain/reps/get_all_school_repository.dart';
import '../datasouce/get_all_school_remote_datasource.dart';

@LazySingleton(as: GetAllSchoolRepository)
class GetAllSchoolRepositoryIml implements GetAllSchoolRepository {
  final GetAllSchoolRemoteDatasource getAllSchoolRemoteDatasource;
  GetAllSchoolRepositoryIml({required this.getAllSchoolRemoteDatasource});

  @override
  Future<Either<Failure, List<SchoolEntity>>> getAllSchool({required int page, required int limit}) async {
    try{
      final result = await getAllSchoolRemoteDatasource.getAllSchool(page: page, limit: limit);
      return Right(result.map((e) => e.toEntity,).toList());
    }catch(e){
      return Left(Failure(err: e.toString()));
    }
  }

}