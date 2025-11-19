import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:app_smartedu_3220/features/post/domain/repo/post_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetDetailPostUsecase implements Usecase<PostEntity, int> {
  final PostRepository postRepository;

  GetDetailPostUsecase({required this.postRepository});

  @override
  Future<Either<Failure, PostEntity>> call(int param) async {
    return await postRepository.getDetailPost(id: param);
  }
}
