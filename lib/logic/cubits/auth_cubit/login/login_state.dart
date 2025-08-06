part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}
final class LoginLoading extends LoginState {}
final class LoginLoaded extends LoginState {
  final LoginModel resData;
  LoginLoaded(this.resData);
}
final class LoginError extends LoginState {}

final class ToggleUpdate extends LoginState {
  bool remember;
  ToggleUpdate(this.remember);
}
