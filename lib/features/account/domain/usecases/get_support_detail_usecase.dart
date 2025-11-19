import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/support_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/repos/general_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSupportDetailUsecase implements Usecase<SupportEntity, int> {
  final GeneralRepository generalRepository;

  GetSupportDetailUsecase({required this.generalRepository});

  @override
  Future<Either<Failure, SupportEntity>> call(int param) async {
    return await generalRepository.getSupportDetail(id: param);
  }
}
