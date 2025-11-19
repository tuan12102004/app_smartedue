part of 'home_bloc.dart';

@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState({
    @Default(false) bool isLoading,
    SliderEntity? sliders,
    StatisticEntity? statistic,
    List<ProductEntity>? productFeatured,
    Failure? failure,
  }) = _HomeState;
}