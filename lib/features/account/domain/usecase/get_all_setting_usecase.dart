import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/setting_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../repos/account_repository.dart';

@Injectable()
class GetAllSettingUsecase implements Usecase<List<SettingEntity>,NoParam>{
  final AccountRepository accountRepository;
  GetAllSettingUsecase({required this.accountRepository});

  @override
  Future<Either<Failure, List<SettingEntity>>> call(NoParam param) async {
    return await accountRepository.getAllSetting();
  }
}