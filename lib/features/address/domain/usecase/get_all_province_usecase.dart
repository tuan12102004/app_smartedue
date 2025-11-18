import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/address/domain/etities/province_entity.dart';
import 'package:app_smartedu_3220/features/area/domain/etities/area_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/param/paginator_param.dart';
import '../reps/province_and_ward_repository.dart';
@lazySingleton
class GetAllProvinceUsecase implements Usecase<List<ProvinceEntity>, NoParam> {
  final ProvinceAndWardRepository provinceAndWardRepository;

  GetAllProvinceUsecase({required this.provinceAndWardRepository});

  @override
  Future<Either<Failure, List<ProvinceEntity>>> call(NoParam param) async {
    return await provinceAndWardRepository.getAllProvince();
  }
}
