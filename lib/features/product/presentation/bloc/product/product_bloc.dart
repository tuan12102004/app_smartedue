import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/product/domain/usecase/get_product_detail_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'product_state.dart';
part 'product_event.dart';
part 'product_bloc.freezed.dart';

@injectable
class ProductBloc extends Bloc<ProductEvent,ProductState>{
  final GetProductDetailUsecase getProductDetailUsecase;

  ProductBloc({
    required this.getProductDetailUsecase
  }) : super(const _ProductState()){
    on<GetProductDetail>(_onGetProductDetail);
  }

  void _onGetProductDetail(GetProductDetail event, Emitter<ProductState> emit) async {
    emit(state.copyWith(isLoading: true));

    final res = await getProductDetailUsecase(event.id);

    res.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) => emit(state.copyWith(isLoading: false, detailProduct: result)),
    );
  }
}