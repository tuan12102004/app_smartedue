part of 'wallet_bloc.dart';

@freezed
sealed class WalletState with _$WalletState {
  const factory WalletState({
    @Default(false) bool isLoading,
    @Default(false) bool success,
    WalletEntity? wallet,
    Failure? failure
}) = _WalletState;
}
