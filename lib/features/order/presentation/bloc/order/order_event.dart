part of 'order_bloc.dart';

@freezed
sealed class OrderEvent with _$OrderEvent {
  const factory OrderEvent.getOrderDetail({
    required int id,
  }) = GetOrderDetail;

  const factory OrderEvent.addNewOrder({
    required int idCustomer,
    required List<CartItem> cartItems,
  }) = AddNewOrder;
}