import 'package:app_smartedu_3220/common/models/product/product/product_model.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/home/data/datasources/home_remote_datasource.dart';
import 'package:app_smartedu_3220/features/home/data/models/slider/slider/slider_model.dart';
import 'package:app_smartedu_3220/features/home/data/models/statistic/statistic/statistic_model.dart';
import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/slider/slider_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/entities/statistic/statistic_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/repos/home_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDatasource homeRemoteDatasource;

  HomeRepositoryImpl({required this.homeRemoteDatasource});

  @override
  Future<Either<Failure, SliderEntity>> getSliders() async {
    try {
      final res = await homeRemoteDatasource.getSliders();
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, StatisticEntity>> getStatistic() async {
    try {
      final res = await homeRemoteDatasource.getStatistic();
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProductFeatured() async {
    try {
      final res = await homeRemoteDatasource.getProductFeatured();
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }
}
