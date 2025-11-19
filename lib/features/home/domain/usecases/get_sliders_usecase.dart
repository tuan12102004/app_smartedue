import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/slider/slider_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/repos/home_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSlidersUsecase implements Usecase<SliderEntity, NoParam> {
  final HomeRepository homeRepository;

  GetSlidersUsecase({required this.homeRepository});

  @override
  Future<Either<Failure, SliderEntity>> call(NoParam param) async {
    return await homeRepository.getSliders();
  }
}
