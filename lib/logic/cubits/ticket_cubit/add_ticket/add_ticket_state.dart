part of 'add_ticket_cubit.dart';

@immutable
sealed class AddTicketState {}

final class AddTicketInitial extends AddTicketState {}
final class AddTicketFilesUpdated extends AddTicketState {}
