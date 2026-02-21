import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/order_detail_entity.dart';
import '../attribute_variation_model/attribute_variation_model.dart';
import '../commission_type_model/commission_type_model.dart';


part 'order_detail_model.freezed.dart';
part 'order_detail_model.g.dart';

@freezed
sealed class OrderDetailModel with _$OrderDetailModel {
  const factory OrderDetailModel({
    int? id,
    @JsonKey(name: 'product_id') int? productId,
    String? name,
    int? price,
    String? image,
    int? qty,
    String? desc,
    @JsonKey(name: 'commission_type') CommissionTypeModel? commissionType,
    @JsonKey(name: 'commission_value') int? commissionValue,
    @JsonKey(name: 'commission_amount') int? commissionAmount,
    @JsonKey(name: 'attribute_variations') List<AttributeVariationModel>? attributeVariations,
  }) = _OrderDetailModel;

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailModelFromJson(json);
}

extension OrderDetailModelExt on OrderDetailModel {
  OrderDetailEntity get toEntity => OrderDetailEntity(
    id: id,
    productId: productId,
    name: name,
    price: price,
    image: image,
    qty: qty,
    desc: desc,
    commissionType: commissionType?.toEntity,
    commissionValue: commissionValue,
    commissionAmount: commissionAmount,
    attributeVariations:
    attributeVariations?.map((e) => e.toEntity).toList(),
  );
}
