import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:app_smartedu_3220/features/post/domain/repo/post_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetPostsUsecase
    implements Usecase<List<PostEntity>, PaginatorParam<String>> {
  final PostRepository postRepository;

  GetPostsUsecase({required this.postRepository});

  @override
  Future<Either<Failure, List<PostEntity>>> call(
    PaginatorParam<String> param,
  ) async {
    return await postRepository.getPosts(
      limit: param.limit,
      page: param.page,
      keyword: param.param,
    );
  }
}
