import 'package:app_smartedu_3220/common/models/product/attribute_variation/attribute_variation_model.dart';
import 'package:app_smartedu_3220/common/models/product/commission_type/commission_type_model.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_detail_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_detail_model.freezed.dart';
part 'order_detail_model.g.dart';

@freezed
sealed class OrderDetailModel with _$OrderDetailModel {
  factory OrderDetailModel({
    required int? id,
    required int? productId,
    required String? name,
    required double? price,
    required String? image,
    required int? qty,
    required String? desc,
    required double? commissionValue,
    required double? commissionAmount,
    required CommissionTypeModel? commissionType,
    required List<AttributeVariationModel>? attributeVariations,
  }) = _OrderDetailModel;

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailModelFromJson(json);
}

extension OrderDetailModelX on OrderDetailModel {
  OrderDetailEntity get toEntity => OrderDetailEntity(
    id: id,
    productId: productId,
    name: name,
    price: price,
    image: image,
    qty: qty,
    desc: desc,
    commissionValue: commissionValue,
    commissionAmount: commissionAmount,
    commissionType: commissionType?.toEntity,
    attributeVariations: attributeVariations
        ?.map((item) => item.toEntity)
        .toList(),
  );
}
