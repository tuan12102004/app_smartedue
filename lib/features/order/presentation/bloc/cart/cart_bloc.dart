import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/common/entities/product/variation_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/cart_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'cart_state.dart';
part 'cart_event.dart';
part 'cart_bloc.freezed.dart';

@lazySingleton
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<UpdateCartItem>(_onUpdateCartItem);
    on<ClearCart>(_onClearCart);
  }

  void _onAddToCart(AddToCart event, Emitter<CartState> emit) {
    final items = List<CartItem>.from(state.items);

    final existingIndex = items.indexWhere(
      (item) =>
          item.product.id == event.product.id &&
          item.selectedVariation.id == event.selectedVariation.id,
    );

    if (existingIndex != -1) {
      items[existingIndex] = CartItem(
        product: event.product,
        selectedVariation: event.selectedVariation,
        typeAttributeName: event.typeAttributeName,
        choiceAttributeName: event.choiceAttributeName,
      );
    } else {
      items.add(
        CartItem(
          product: event.product,
          selectedVariation: event.selectedVariation,
          typeAttributeName: event.typeAttributeName,
          choiceAttributeName: event.choiceAttributeName,
        ),
      );
    }

    emit(state.copyWith(items: items));
  }

  void _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    final items = List<CartItem>.from(state.items);
    items.removeAt(event.index);
    emit(state.copyWith(items: items));
  }

  void _onUpdateCartItem(UpdateCartItem event, Emitter<CartState> emit) {
    final items = List<CartItem>.from(state.items);
    if (event.index < items.length) {
      items[event.index] = CartItem(
        product: event.product,
        selectedVariation: event.selectedVariation,
        typeAttributeName: event.typeAttributeName,
        choiceAttributeName: event.choiceAttributeName,
      );
      emit(state.copyWith(items: items));
    }
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    emit(state.copyWith(items: []));
  }
}
