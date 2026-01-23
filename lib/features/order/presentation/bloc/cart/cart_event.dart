part of 'cart_bloc.dart';

@freezed
sealed class CartEvent with _$CartEvent {
  const factory CartEvent.addToCart({
    required ProductEntity product,
    required VariationEntity selectedVariation,
    required String typeAttributeName,
    required String choiceAttributeName,
  }) = AddToCart;

  const factory CartEvent.removeFromCart({required int index}) = RemoveFromCart;

  const factory CartEvent.clearCart() = ClearCart;

  const factory CartEvent.updateCartItem({
    required int index,
    required ProductEntity product,
    required VariationEntity selectedVariation,
    required String typeAttributeName,
    required String choiceAttributeName,
  }) = UpdateCartItem;
}
