import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/bank_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/balance_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_all_banks_usecase.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_balance_usecase.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/request_withdraw_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'wallet_state.dart';
part 'wallet_event.dart';
part 'wallet_bloc.freezed.dart';

@lazySingleton
class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final GetAllBanksUsecase getAllBanksUsecase;
  final GetBalanceUsecase getBalanceUsecase;
  final RequestWithdrawUsecase requestWithdrawUsecase;

  WalletBloc({
    required this.getAllBanksUsecase,
    required this.getBalanceUsecase,
    required this.requestWithdrawUsecase,
  }) : super(const WalletState()) {
    on<GetAllBanks>(_onGetAllBanks);
    on<GetBalance>(_onGetBalance);
    on<RequestWithdraw>(_onRequestWithdraw);
  }

  void _onGetAllBanks(GetAllBanks event, Emitter<WalletState> emit) async {
    emit(state.copyWith(isLoading: true));

    final res = await getAllBanksUsecase(NoParam());

    res.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (banks) => emit(state.copyWith(isLoading: false, bankList: banks)),
    );
  }

  void _onGetBalance(GetBalance event, Emitter<WalletState> emit) async {
    emit(state.copyWith(isLoading: true));

    final res = await getBalanceUsecase(NoParam());

    res.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (balance) => emit(
        state.copyWith(
          isLoading: false,
          balance: balance,
          isRequestWithdrawSuccess: false,
        ),
      ),
    );
  }

  void _onRequestWithdraw(
    RequestWithdraw event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final res = await requestWithdrawUsecase(
      RequestWithdrawParams(
        amount: event.amount,
        bankId: event.bankId,
        bankAccountNumber: event.bankAccountNumber,
      ),
    );

    res.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) => emit(
        state.copyWith(isLoading: false, isRequestWithdrawSuccess: result),
      ),
    );
  }
}
