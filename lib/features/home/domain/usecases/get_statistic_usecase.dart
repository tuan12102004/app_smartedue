import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/statistic/statistic_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/repos/home_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetStatisticUsecase implements Usecase<StatisticEntity, NoParam> {
  final HomeRepository homeRepository;

  GetStatisticUsecase({required this.homeRepository});

  @override
  Future<Either<Failure, StatisticEntity>> call(NoParam param) async {
    return await homeRepository.getStatistic();
  }
}
