part of 'ticket_accept_declined_cubit.dart';

@immutable
sealed class TicketAcceptDeclinedState {}

final class TicketAcceptDeclinedInitial extends TicketAcceptDeclinedState {}
final class TicketAcceptDeclinedWaiting extends TicketAcceptDeclinedState {}
final class TicketAcceptDeclinedDone extends TicketAcceptDeclinedState {
  // final dynamic responseData;
  // TicketAcceptDeclinedDone(this.responseData);
}
final class TicketAcceptDeclinedIssue extends TicketAcceptDeclinedState {}
