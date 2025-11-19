import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/setting_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/repos/general_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSettingGeneralUsecase
    implements Usecase<List<SettingEntity>, NoParam> {
  final GeneralRepository generalRepository;

  GetSettingGeneralUsecase({required this.generalRepository});

  @override
  Future<Either<Failure, List<SettingEntity>>> call(NoParam param) async {
    return await generalRepository.getSettingGeneral();
  }
}
