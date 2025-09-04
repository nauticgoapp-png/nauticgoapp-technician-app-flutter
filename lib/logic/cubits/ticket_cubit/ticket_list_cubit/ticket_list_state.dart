part of 'ticket_list_cubit.dart';

@immutable
sealed class TicketListState {}

final class TicketListInitial extends TicketListState {}
final class TicketListLoading extends TicketListState {}
final class TicketListDone extends TicketListState {
  final TechnicianJobModel response;
  TicketListDone(this.response);
}
final class TicketListError extends TicketListState {}
