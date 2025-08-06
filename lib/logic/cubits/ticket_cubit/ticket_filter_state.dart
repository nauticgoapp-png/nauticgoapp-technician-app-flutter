part of 'ticket_filter_cubit.dart';

@immutable
sealed class TicketFilterState {}

final class TicketFilterInitial extends TicketFilterState {}
class TicketFilterDropdownUpdated extends TicketFilterState {}
final class TicketFilterLoaded extends TicketFilterState {}
final class TicketFilterLoading extends TicketFilterState {}
final class TicketFilterError extends TicketFilterState {}
class TicketFilterDateUpdated extends TicketFilterState {}
