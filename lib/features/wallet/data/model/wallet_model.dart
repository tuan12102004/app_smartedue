import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/wallet_entity.dart';

part 'wallet_model.freezed.dart';
part 'wallet_model.g.dart';

@freezed
sealed class WalletModel with _$WalletModel {
  const factory WalletModel({
    @JsonKey(name: 'wallet_vnd') required int? walletVnd,
    @JsonKey(name: 'wallet_point') required int? walletPoint,
    @JsonKey(name: 'commission_pending') required int? commissionPending,
  }) = _WalletModel;

  factory WalletModel.fromJson(Map<String, dynamic> json) =>
      _$WalletModelFromJson(json);
}

// Extension để convert sang Entity
extension WalletModelX on WalletModel {
  WalletEntity get toEntity => WalletEntity(
    walletVnd: walletVnd,
    walletPoint: walletPoint,
    commissionPending: commissionPending,
  );
}
