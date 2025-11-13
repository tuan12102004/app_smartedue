// school_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/converter.dart';
import '../../domain/entities/school_entity.dart';

part 'school_model.freezed.dart';

part 'school_model.g.dart';

@freezed
sealed class SchoolModel with _$SchoolModel {
  const factory SchoolModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    String? name,
    String? address,
    String? province,
    String? ward,
  }) = _SchoolModel;

  factory SchoolModel.fromJson(Map<String, dynamic> json) =>
      _$SchoolModelFromJson(json);
}

extension SchoolModelX on SchoolModel {
  SchoolEntity get toEntity => SchoolEntity(
    id: id,
    name: name,
    address: address,
    province: province,
    ward: ward,
  );
}
