import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/common/models/api_res_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/post/data/model/post/post_model.dart';
import 'package:injectable/injectable.dart';

abstract interface class PostRemoteDatasource {
  Future<List<PostModel>> getPosts({
    required int limit,
    required int page,
    required String? keyword,
  });

  Future<PostModel> getDetailPost({required int id});
}

@Injectable(as: PostRemoteDatasource)
class PostRemoteDatasourceImpl implements PostRemoteDatasource {
  final DioClient dioClient;

  PostRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<List<PostModel>> getPosts({
    required int limit,
    required int page,
    required String? keyword,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.posts,
        DioMethod.get,
        param: {'page': page, 'limit': limit, 'keyword': keyword},
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<PostModel>>.fromJson(
        res.data,
        (rawJson) => List<PostModel>.from(
          (rawJson as List<dynamic>).map((el) => PostModel.fromJson(el)),
        ),
      );

      return dataParser.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }

  @override
  Future<PostModel> getDetailPost({required int id}) async {
    try {
      final res = await dioClient.request(
        "${ApiUrls.posts}/$id",
        DioMethod.get,
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<PostModel>.fromJson(
        res.data,
        (rawJson) => PostModel.fromJson(rawJson as Map<String, dynamic>),
      );

      return dataParser.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }
}
