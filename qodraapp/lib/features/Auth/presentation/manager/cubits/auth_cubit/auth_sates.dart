abstract class AuthSates {}

class AuthSateInit extends AuthSates {}

class AuthLoading extends AuthSates {}

class AuthFaluire extends AuthSates {
  final String errorMessage;
  AuthFaluire({required this.errorMessage});
}

class AuthSucsess extends AuthSates {
  final String token;
  AuthSucsess({required this.token});
}

class ResetPasswordSucsess extends AuthSates {
 
}