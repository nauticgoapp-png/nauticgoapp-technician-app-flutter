part of 'change_password_cubit.dart';

@immutable
sealed class ChangePasswordState {}

final class ChangePasswordInitial extends ChangePasswordState {}
final class ChangePasswordWaiting extends ChangePasswordState {}
final class ChangePasswordDone extends ChangePasswordState {}
final class ChangePasswordError extends ChangePasswordState {}
