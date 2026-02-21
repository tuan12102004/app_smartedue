import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/staff_entity.dart';

part 'staff_model.freezed.dart';
part 'staff_model.g.dart';

@freezed
sealed class StaffModel with _$StaffModel {
  const factory StaffModel({int? id, String? name}) = _StaffModel;

  factory StaffModel.fromJson(Map<String, dynamic> json) => _$StaffModelFromJson(json);
}

extension StaffModelExt on StaffModel {
  StaffEntity get toEntity => StaffEntity(id: id, name: name);
}
