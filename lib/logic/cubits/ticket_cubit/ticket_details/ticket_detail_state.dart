part of 'ticket_detail_cubit.dart';

@immutable
sealed class TicketDetailState {}

final class TicketDetailInitial extends TicketDetailState {}
final class TicketDetailSuccess extends TicketDetailState {
  final TicketDetailModel? dataResponse;
  TicketDetailSuccess(this.dataResponse);
}
final class TicketDetailWaiting extends TicketDetailState {}
final class TicketDetailError extends TicketDetailState {}
