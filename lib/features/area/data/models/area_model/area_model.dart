import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../core/utils/converter.dart';
import '../../../domain/etities/area_entity.dart';

part 'area_model.freezed.dart';
part 'area_model.g.dart';

@freezed
sealed class AreaModel with _$AreaModel {
  const factory AreaModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? name,
  }) = _AreaModel;

  factory AreaModel.fromJson(Map<String, dynamic> json) => _$AreaModelFromJson(json);
}

extension AreaModelX on AreaModel {
  AreaEntity get toEntity => AreaEntity(id: id, name: name);
}
