part of 'product_bloc.dart';

@freezed
sealed class ProductEvent with _$ProductEvent {
  const factory ProductEvent.getProductDetail({required int id}) = GetProductDetail;
}