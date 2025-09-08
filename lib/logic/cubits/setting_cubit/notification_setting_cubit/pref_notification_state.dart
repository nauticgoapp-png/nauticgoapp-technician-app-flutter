part of 'pref_notification_cubit.dart';

sealed class PrefNotificationState {}

final class PrefNotificationInitial extends PrefNotificationState {}
final class PrefNotificationLoading extends PrefNotificationState {}
final class PrefNotificationDone extends PrefNotificationState {
  final PrefrenceModel response;
  PrefNotificationDone(this.response);
}
final class PrefNotificationIssue extends PrefNotificationState {}

final class PrefSubDone extends PrefNotificationState {
  final PrefrenceSubmitModel submitResponse;
  PrefSubDone(this.submitResponse);
}
final class PrefSubLoading extends PrefNotificationState {}
final class PrefSubIssue extends PrefNotificationState {}
