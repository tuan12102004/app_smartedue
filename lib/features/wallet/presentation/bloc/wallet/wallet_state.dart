part of 'wallet_bloc.dart';

@freezed
sealed class WalletState with _$WalletState {
  const factory WalletState({
    @Default(false) bool isLoading,
    @Default(false) bool isRequestWithdrawSuccess,
    List<BankEntity>? bankList,
    BalanceEntity? balance,
    Failure? failure,
  }) = _WalletState;
}
