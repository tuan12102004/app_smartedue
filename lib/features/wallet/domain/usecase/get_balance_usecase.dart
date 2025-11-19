import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/balance_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/repo/wallet_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetBalanceUsecase implements Usecase<BalanceEntity, NoParam> {
  final WalletRepository walletRepository;

  GetBalanceUsecase({required this.walletRepository});

  @override
  Future<Either<Failure, BalanceEntity>> call(NoParam param) async {
    return await walletRepository.getBalance();
  }
}
