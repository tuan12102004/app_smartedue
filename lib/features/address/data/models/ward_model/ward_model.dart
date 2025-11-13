// ward_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/etities/ward_entity.dart';
import '../../../../../core/utils/converter.dart'; // optional

part 'ward_model.freezed.dart';
part 'ward_model.g.dart';

@freezed
sealed class WardModel with _$WardModel {
  const factory WardModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? name,
  }) = _WardModel;

  factory WardModel.fromJson(Map<String, dynamic> json) => _$WardModelFromJson(json);
}

extension WardModelX on WardModel {
  WardEntity get toEntity => WardEntity(id: id, name: name);
}
