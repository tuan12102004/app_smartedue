import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/address/domain/etities/province_entity.dart';
import 'package:app_smartedu_3220/features/address/domain/etities/ward_entity.dart';
import 'package:app_smartedu_3220/features/area/domain/etities/area_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/param/paginator_param.dart';
import '../reps/province_and_ward_repository.dart';

class GetAllWardParam {
  final int provinceId;

  GetAllWardParam({required this.provinceId});
}
@lazySingleton
class GetAllWardUsecase implements Usecase<List<WardEntity>, GetAllWardParam> {
  final ProvinceAndWardRepository provinceAndWardRepository;

  GetAllWardUsecase({required this.provinceAndWardRepository});

  @override
  Future<Either<Failure, List<WardEntity>>> call(GetAllWardParam param) async {
    return await provinceAndWardRepository.getAllWard(
      provinceId: param.provinceId,
    );
  }
}
