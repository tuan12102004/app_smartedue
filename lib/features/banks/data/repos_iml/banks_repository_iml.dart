import 'package:app_smartedu_3220/features/account/data/models/bank_model/bank_model.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../account/domain/entities/bank_entity.dart';
import '../../domain/repos/bank_repository.dart';
import '../datasource/banks_remote_datasource.dart';

class BanksRepositoryIml implements BankRepository{
  final BanksRemoteDatasource banksRemoteDatasource;
  BanksRepositoryIml({required this.banksRemoteDatasource});
  @override
  Future<Either<Failure, List<BankEntity>>> getAllBanks({required int page, required int limit}) async {
    try {
      final result = await banksRemoteDatasource.getAllBanks(
        page: page,
        limit: limit,
      );
      return Right(result.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}