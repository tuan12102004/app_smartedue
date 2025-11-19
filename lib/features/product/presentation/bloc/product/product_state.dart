part of 'product_bloc.dart';

@freezed
sealed class ProductState with _$ProductState {
  const factory ProductState({
    @Default(false) bool isLoading,
    ProductEntity? detailProduct,
    Failure? failure,
  }) = _ProductState;
}
