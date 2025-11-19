part of 'order_bloc.dart';

@freezed
sealed class OrderState with _$OrderState {
  const factory OrderState({
    @Default(false) bool isLoading,
    @Default(false) bool isAddNewOrderSuccess,
    OrderEntity? detailOrder,
    Failure? failure,
  }) = _OrderState;
}