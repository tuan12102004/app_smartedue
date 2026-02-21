part of 'wallet_bloc.dart';

@freezed
class WalletEvent with _$WalletEvent {
  const factory WalletEvent.getBalance() = GetBalance;
  const factory WalletEvent.checkBalance({
    required double total, required String type
}) = CheckBalance;
  const factory WalletEvent.withdrawBalance({
    required String bankAccountNumber,
    required double bankId,
    required double amount,
}) = WithdrawBalance;
}
