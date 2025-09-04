part of 'notification_log_cubit.dart';

@immutable
sealed class NotificationLogState {}

final class NotificationLogInitial extends NotificationLogState {}
final class NotificationLogWait extends NotificationLogState {}
final class NotificationLogDone extends NotificationLogState {
  final NotificationLogModel data;
  NotificationLogDone(this.data);
}
final class NotificationLogIssue extends NotificationLogState {}
