import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/slider/slider_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/statistic/statistic_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/usecases/get_product_featured_usecase.dart';
import 'package:app_smartedu_3220/features/home/domain/usecases/get_sliders_usecase.dart';
import 'package:app_smartedu_3220/features/home/domain/usecases/get_statistic_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'home_state.dart';
part 'home_event.dart';
part 'home_bloc.freezed.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetSlidersUsecase getSlidersUsecase;
  final GetStatisticUsecase getStatisticUsecase;
  final GetProductFeaturedUsecase getProductFeaturedUsecase;

  HomeBloc({
    required this.getSlidersUsecase,
    required this.getStatisticUsecase,
    required this.getProductFeaturedUsecase,
  }) : super(_HomeState()) {
    on<LoadDataHome>(_onLoadDataHome);
  }

  void _onLoadDataHome(LoadDataHome event, Emitter<HomeState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await Future.wait([
      getSlidersUsecase(NoParam()),
      getStatisticUsecase(NoParam()),
      getProductFeaturedUsecase(NoParam()),
    ]);

    final slidersResult = result[0] as Either<Failure, SliderEntity>;
    final statisticResult = result[1] as Either<Failure, StatisticEntity>;
    final productFeaturedResult =
        result[2] as Either<Failure, List<ProductEntity>>;

    if (slidersResult.isLeft()) {
      final err = slidersResult.fold((l) => l, (_) => null)!;
      emit(state.copyWith(isLoading: false, failure: err));
      return;
    }

    if (statisticResult.isLeft()) {
      final err = statisticResult.fold((l) => l, (_) => null)!;
      emit(state.copyWith(isLoading: false, failure: err));
      return;
    }

    if (productFeaturedResult.isLeft()) {
      final err = productFeaturedResult.fold((l) => l, (_) => null)!;
      emit(state.copyWith(isLoading: false, failure: err));
      return;
    }

    final sliders = slidersResult.fold((l) {}, (r) => r);
    final statistic = statisticResult.fold((l) {}, (r) => r);
    final productFeatured = productFeaturedResult.fold((l) {}, (r) => r);

    emit(
      state.copyWith(
        isLoading: false,
        failure: null,
        sliders: sliders,
        statistic: statistic,
        productFeatured: productFeatured,
      ),
    );
  }
}
