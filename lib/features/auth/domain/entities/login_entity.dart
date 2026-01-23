class LoginEntity {
  final String accessToken;
  final String refreshToken;
  final int status;

  LoginEntity({required this.accessToken, required this.refreshToken, required this.status});
}
