import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';

class Failure {
  final String err;
  final ServerExceptionType type;

  Failure({required this.err, this.type = ServerExceptionType.api});
}
