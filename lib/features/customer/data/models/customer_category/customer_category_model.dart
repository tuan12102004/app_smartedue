import 'package:app_smartedu_3220/features/customer/domain/entites/customer_category_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_category_model.freezed.dart';
part 'customer_category_model.g.dart';

@freezed
sealed class CustomerCategoryModel with _$CustomerCategoryModel {
  factory CustomerCategoryModel({
    required int? id,
    required String? code,
    required String? name,
    required String? description,
  }) = _CustomerCategoryModel;

  factory CustomerCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerCategoryModelFromJson(json);
}

extension CustomerCategoryModelX on CustomerCategoryModel {
  CustomerCategoryEntity get toEntity => CustomerCategoryEntity(
    id: id,
    code: code,
    name: name,
    description: description,
  );
}
