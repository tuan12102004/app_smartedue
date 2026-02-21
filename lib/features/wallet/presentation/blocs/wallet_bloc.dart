import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/wallet_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_balance_usecase.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/withdraw_balance_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecase/check_balance_usecase.dart';

part 'wallet_event.dart';

part 'wallet_state.dart';

part 'wallet_bloc.freezed.dart';

@LazySingleton()
class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final CheckBalanceUsecase checkBalanceUsecase;
  final GetBalanceUsecase getBalanceUsecase;
  final WithdrawBalanceUsecase withdrawBalanceUsecase;

  WalletBloc({
    required this.checkBalanceUsecase,
    required this.getBalanceUsecase,
    required this.withdrawBalanceUsecase,
  }) : super(const WalletState()) {
    on<GetBalance>(_onGetBalance);
    on<CheckBalance>(_onCheckBalance);
    on<WithdrawBalance>(_onWithdrawBalance);
  }

  void _onGetBalance(GetBalance event, Emitter<WalletState> emit) async {
    emit(state.copyWith(isLoading: true));
    final result = await getBalanceUsecase.call(NoParam());
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (wallet) => emit(state.copyWith(isLoading: false, wallet: wallet)),
    );
  }

  void _onCheckBalance(CheckBalance event, Emitter<WalletState> emit) async {
    emit(state.copyWith(isLoading: true));
    final result = await checkBalanceUsecase.call(
      CheckBalancePrams(total: event.total, type: event.type),
    );
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (_) => emit(state.copyWith(isLoading: false, success: true)),
    );
  }

  void _onWithdrawBalance(
    WithdrawBalance event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final result = await withdrawBalanceUsecase.call(WithdrawBalancePrams(
        bankAccountNumber: event.bankAccountNumber,
        bankId: event.bankId,
        amount: event.amount));
    result.fold(
          (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
          (_) => emit(state.copyWith(isLoading: false, success: true)),
    );
  }
}
