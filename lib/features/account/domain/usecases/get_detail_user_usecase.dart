import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/profile_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/repos/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetDetailUserUsecase implements Usecase<ProfileEntity, NoParam> {
  final ProfileRepository profileRepository;

  GetDetailUserUsecase({required this.profileRepository});

  @override
  Future<Either<Failure, ProfileEntity>> call(NoParam param) async {
    return await profileRepository.getDetailUser();
  }
}
