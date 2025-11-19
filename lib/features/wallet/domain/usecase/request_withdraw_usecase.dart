import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/wallet/domain/repo/wallet_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class RequestWithdrawUsecase implements Usecase<bool, RequestWithdrawParams> {
  final WalletRepository walletRepository;

  RequestWithdrawUsecase({required this.walletRepository});

  @override
  Future<Either<Failure, bool>> call(RequestWithdrawParams param) async {
    return await walletRepository.requestWithdraw(
      amount: param.amount,
      bankAccountNumber: param.bankAccountNumber,
      bankId: param.bankId,
    );
  }
}

class RequestWithdrawParams {
  final double amount;
  final int bankId;
  final String bankAccountNumber;

  RequestWithdrawParams({
    required this.amount,
    required this.bankId,
    required this.bankAccountNumber,
  });
}
