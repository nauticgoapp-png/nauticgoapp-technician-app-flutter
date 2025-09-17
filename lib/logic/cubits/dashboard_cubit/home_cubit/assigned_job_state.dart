part of 'assigned_job_cubit.dart';

@immutable
sealed class AssignedJobState {}

final class AssignedJobInitial extends AssignedJobState {}
final class AssignedJobLoading extends AssignedJobState {}
final class AssignedJobSuccess extends AssignedJobState {
  final AssignedJobModel assignedResponse;
  AssignedJobSuccess(this.assignedResponse);
}
final class AssignedJobError extends AssignedJobState {}

final class AssignedSosLoading extends AssignedJobState {}
final class AssignedSosDone extends AssignedJobState {
  final AssignedSosList response;
  AssignedSosDone(this.response);
}
final class AssignedSosIssue extends AssignedJobState {}
