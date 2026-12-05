abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;
  LoginEvent({required this.email, required this.password});
}

class SignUpEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  SignUpEvent({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });
}
