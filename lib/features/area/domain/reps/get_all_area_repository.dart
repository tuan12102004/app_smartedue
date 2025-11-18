import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../etities/area_entity.dart';

abstract interface class GetAllAreaRepository {
  Future<Either<Failure, List<AreaEntity>>> getAllArea({
    required int page,
    required int limit,
  });
}
