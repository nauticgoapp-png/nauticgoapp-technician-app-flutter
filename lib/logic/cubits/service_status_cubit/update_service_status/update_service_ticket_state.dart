part of 'update_service_ticket_cubit.dart';

@immutable
sealed class UploadStatusState {}

final class UploadStatusInitial extends UploadStatusState {}
final class UploadStatusFilesUpdated extends UploadStatusState {}



final class CreateTicketLoading extends UploadStatusState {}
final class CreateTicketLoaded extends UploadStatusState {
  final dynamic responseData;
  CreateTicketLoaded({this.responseData});
  }
final class CreateTicketError extends UploadStatusState {
  final dynamic errorResponse;
  CreateTicketError(this.errorResponse);

}










final class AddFileLoading extends UploadStatusState {}
final class AddFileDone extends UploadStatusState {}