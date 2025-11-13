import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/school_entity.dart';

abstract interface class GetAllSchoolRepository {
  Future<Either<Failure, List<SchoolEntity>>> getAllSchool({
    required int page,
    required int limit,
  });
}
