import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/school/domain/entities/school_entity.dart';
import 'package:app_smartedu_3220/features/school/domain/reps/get_all_school_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetAllSchoolUsecase
    implements Usecase<List<SchoolEntity>, PaginatorParam<NoParam>> {
  final GetAllSchoolRepository getAllSchoolRepository;
  GetAllSchoolUsecase({required this.getAllSchoolRepository});
  @override
  Future<Either<Failure, List<SchoolEntity>>> call(
    PaginatorParam<NoParam> param,
  ) async {
    return await getAllSchoolRepository.getAllSchool(
      page: param.page,
      limit: param.limit,
    );
  }
}
