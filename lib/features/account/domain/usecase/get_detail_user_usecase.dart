import 'package:app_smartedu_3220/features/account/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repos/account_repository.dart';

@Injectable()
class GetDetailUserUsecase implements Usecase<UserEntity,NoParam>{
  final AccountRepository accountRepository;
  GetDetailUserUsecase({required this.accountRepository});

  @override
  Future<Either<Failure, UserEntity>> call(NoParam param) async {
    return await accountRepository.getDetailUser();
  }
}