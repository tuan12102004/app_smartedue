import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';

class ServerException implements Exception {
  final String err;
  final ServerExceptionType type;

  ServerException({required this.err, this.type = ServerExceptionType.api});
}
