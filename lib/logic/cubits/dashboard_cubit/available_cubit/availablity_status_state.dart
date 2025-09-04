part of 'availablity_status_cubit.dart';

@immutable
sealed class AvailablityStatusState {}

final class AvailablityStatusInitial extends AvailablityStatusState {}
final class AvailablityStatusLoading extends AvailablityStatusState {}
final class AvailablityStatusDone extends AvailablityStatusState {
  final dynamic responseData;
  AvailablityStatusDone(this.responseData);
}
final class AvailablityStatusIssue extends AvailablityStatusState {}
