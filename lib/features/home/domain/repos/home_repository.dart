import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/slider/slider_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/statistic/statistic_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class HomeRepository {
  Future<Either<Failure, SliderEntity>> getSliders();

  Future<Either<Failure, StatisticEntity>> getStatistic();
  
  Future<Either<Failure, List<ProductEntity>>> getProductFeatured();
}
