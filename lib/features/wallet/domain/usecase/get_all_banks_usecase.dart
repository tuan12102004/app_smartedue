import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/bank_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/repo/wallet_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllBanksUsecase implements Usecase<List<BankEntity>, NoParam> {
  final WalletRepository walletRepository;

  GetAllBanksUsecase({required this.walletRepository});

  @override
  Future<Either<Failure, List<BankEntity>>> call(NoParam param) async {
    return await walletRepository.getAllBanks();
  }
}
