import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/area/data/models/area_model/area_model.dart';
import 'package:dartz/dartz.dart';
import '../../domain/etities/area_entity.dart';
import '../../domain/reps/get_all_area_repository.dart';
import '../datasouce/get_all_are_remote_datasource.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: GetAllAreaRepository)
class GetAllAreaRepositoryIml implements GetAllAreaRepository {
  final GetAllAreRemoteDatasource getAllAreRemoteDatasource;
  GetAllAreaRepositoryIml({required this.getAllAreRemoteDatasource});
  @override
  Future<Either<Failure, List<AreaEntity>>> getAllArea({required int page, required int limit}) async {
    try{
      final result = await getAllAreRemoteDatasource.getAllArea(page: page, limit: limit);
      return Right(result.map((el) => el.toEntity).toList());
    }catch(e){
      return Left(Failure(err: e.toString()));
    }
  }

}