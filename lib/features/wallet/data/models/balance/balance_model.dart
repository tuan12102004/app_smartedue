import 'package:app_smartedu_3220/features/wallet/domain/entities/balance_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'balance_model.freezed.dart';
part 'balance_model.g.dart';

@freezed
sealed class BalanceModel with _$BalanceModel {
  factory BalanceModel({
    required double? walletVnd,
    required double? walletPoint,
    required double? commissionPending,
  }) = _BalanceModel;

  factory BalanceModel.fromJson(Map<String, dynamic> json) =>
      _$BalanceModelFromJson(json);
}

extension BalanceModelX on BalanceModel {
  BalanceEntity get toEntity => BalanceEntity(
    walletVnd: walletVnd,
    walletPoint: walletPoint,
    commissionPending: commissionPending,
  );
}
