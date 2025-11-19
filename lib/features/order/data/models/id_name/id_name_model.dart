import 'package:app_smartedu_3220/features/order/domain/entities/id_name_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'id_name_model.freezed.dart';
part 'id_name_model.g.dart';

@freezed
sealed class IdNameModel with _$IdNameModel {
  factory IdNameModel({required int? id, required String? name}) = _IdNameModel;

  factory IdNameModel.fromJson(Map<String, dynamic> json) =>
      _$IdNameModelFromJson(json);
}

extension IdNameModelX on IdNameModel {
  IdNameEntity get toEntity => IdNameEntity(id: id, name: name);
}
