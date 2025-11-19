import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/post/data/datasource/post_remote_datasource.dart';
import 'package:app_smartedu_3220/features/post/data/model/post/post_model.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:app_smartedu_3220/features/post/domain/repo/post_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: PostRepository)
class PostRepositoryImpl implements PostRepository {
  final PostRemoteDatasource postRemoteDatasource;

  PostRepositoryImpl({required this.postRemoteDatasource});

  @override
  Future<Either<Failure, List<PostEntity>>> getPosts({
    required int limit,
    required int page,
    required String? keyword,
  }) async {
    try {
      final res = await postRemoteDatasource.getPosts(
        limit: limit,
        page: page,
        keyword: keyword,
      );
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> getDetailPost({required int id}) async {
    try {
      final res = await postRemoteDatasource.getDetailPost(id: id);
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }
}
