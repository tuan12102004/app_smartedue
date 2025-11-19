part of 'wallet_bloc.dart';

@freezed
sealed class WalletEvent with _$WalletEvent {
  const factory WalletEvent.getAllBanks() = GetAllBanks;
  const factory WalletEvent.getBalance() = GetBalance;
  const factory WalletEvent.requestWithdraw({
    required double amount,
    required int bankId,
    required String bankAccountNumber,
  }) = RequestWithdraw;
}
