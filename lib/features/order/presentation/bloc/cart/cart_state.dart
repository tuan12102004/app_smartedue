part of 'cart_bloc.dart';

@freezed
sealed class CartState with _$CartState {
  const factory CartState({
    @Default([]) List<CartItem> items,
  }) = _CartState;
}