import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class PostRepository {
  Future<Either<Failure, List<PostEntity>>> getPosts({
    required int limit,
    required int page,
    required String? keyword,
  });

  Future<Either<Failure, PostEntity>> getDetailPost({
    required int id,
  });
}