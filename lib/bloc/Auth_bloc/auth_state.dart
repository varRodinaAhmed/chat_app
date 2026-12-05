abstract class AuthState {}

final class AuthInitialState extends AuthState {}

final class LogInLoadingState extends AuthState {}

final class LogInSuccessState extends AuthState {}

final class LogInFailureState extends AuthState {
  String errMsg;
  LogInFailureState(this.errMsg);
}

final class SignUpLoadingState extends AuthState {}

final class SignUpSuccessState extends AuthState {}

final class SignUpFailureState extends AuthState {
  String errorMsg;
  SignUpFailureState(this.errorMsg);
}
