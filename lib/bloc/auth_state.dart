abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {}

class AuthFail extends AuthState {
  final String message;

  AuthFail(this.message);
}
