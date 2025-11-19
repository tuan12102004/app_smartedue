import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/cart_item.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/usecase/add_new_order_usecase.dart';
import 'package:app_smartedu_3220/features/order/domain/usecase/get_order_detail_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'order_state.dart';
part 'order_event.dart';
part 'order_bloc.freezed.dart';

@injectable
class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final GetOrderDetailUsecase getOrderDetailUsecase;
  final AddNewOrderUsecase addNewOrderUsecase;

  OrderBloc({
    required this.getOrderDetailUsecase,
    required this.addNewOrderUsecase,
  }) : super(const OrderState()) {
    on<GetOrderDetail>(_onGetOrderDetail);
    on<AddNewOrder>(_onAddNewOrder);
  }

  void _onGetOrderDetail(GetOrderDetail event, Emitter<OrderState> emit) async {
    emit(state.copyWith(isLoading: true));

    final res = await getOrderDetailUsecase(event.id);

    res.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) => emit(state.copyWith(isLoading: false, detailOrder: result)),
    );
  }

  void _onAddNewOrder(AddNewOrder event, Emitter<OrderState> emit) async {
    emit(state.copyWith(isLoading: true));

    final res = await addNewOrderUsecase(
      AddNewOrderParams(
        idCustomer: event.idCustomer,
        cartItems: event.cartItems,
      ),
    );

    res.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (result) =>
          emit(state.copyWith(isLoading: false, isAddNewOrderSuccess: result)),
    );
  }
}
