import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/area/domain/etities/area_entity.dart';
import 'package:app_smartedu_3220/features/area/domain/reps/get_all_area_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetAllAreaUsecase implements Usecase<List<AreaEntity>,PaginatorParam<NoParam>>{
  final GetAllAreaRepository getAllAreaRepository;
  GetAllAreaUsecase({required this.getAllAreaRepository});
  @override
  Future<Either<Failure, List<AreaEntity>>> call(PaginatorParam<NoParam> param) async {
    return await getAllAreaRepository.getAllArea(
        page: param.page, limit: param.limit
    );
  }

}