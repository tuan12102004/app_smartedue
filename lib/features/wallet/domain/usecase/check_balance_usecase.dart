import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../repos/wallet_repository.dart';

class CheckBalancePrams {
  final double total;
  final String type;

  CheckBalancePrams({required this.total, required this.type});
}

@LazySingleton()
class CheckBalanceUsecase implements Usecase<bool, CheckBalancePrams> {
  final WalletRepository walletRepository;

  CheckBalanceUsecase({required this.walletRepository});

  @override
  Future<Either<Failure, bool>> call(CheckBalancePrams param) async {
    return await walletRepository.checkBalance(
      total: param.total,
      type: param.type,
    );
  }
}
