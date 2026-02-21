import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../repos/wallet_repository.dart';

class WithdrawBalancePrams {
  final String bankAccountNumber;
  final double bankId;
  final double amount;

  WithdrawBalancePrams({
    required this.bankAccountNumber,
    required this.bankId,
    required this.amount,
  });
}

@LazySingleton()
class WithdrawBalanceUsecase implements Usecase<bool, WithdrawBalancePrams> {
  final WalletRepository walletRepository;

  WithdrawBalanceUsecase({required this.walletRepository});

  @override
  Future<Either<Failure, bool>> call(WithdrawBalancePrams param) async {
    return await walletRepository.withdrawBalance(
      bankAccountNumber: param.bankAccountNumber,
      bankId: param.bankId,
      amount: param.amount,
    );
  }
}
