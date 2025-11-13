// province_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/etities/province_entity.dart';
import '../../../../../core/utils/converter.dart';

part 'province_model.freezed.dart';
part 'province_model.g.dart';

@freezed
sealed class ProvinceModel with _$ProvinceModel {
  const factory ProvinceModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? name,
  }) = _ProvinceModel;

  factory ProvinceModel.fromJson(Map<String, dynamic> json) => _$ProvinceModelFromJson(json);
}

extension ProvinceModelX on ProvinceModel {
  ProvinceEntity get toEntity => ProvinceEntity(id: id, name: name);
}
