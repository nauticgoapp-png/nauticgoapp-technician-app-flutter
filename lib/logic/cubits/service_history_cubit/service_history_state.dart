part of 'service_history_cubit.dart';

@immutable
sealed class ServiceHistoryState {}

final class ServiceHistoryInitial extends ServiceHistoryState {}
final class ServiceHistoryLoading extends ServiceHistoryState {}
final class ServiceHistoryIssue extends ServiceHistoryState {}

final class ServiceHistoryDone extends ServiceHistoryState {
  final List<Tickets> tickets;
  final int selectedIndex; // 0,1,2
  ServiceHistoryDone({
    required this.tickets,
    required this.selectedIndex,
  });
}


// @immutable
// sealed class ServiceHistoryState {}
//
// final class ServiceHistoryInitial extends ServiceHistoryState {}
// final class ServiceHistoryLoading extends ServiceHistoryState {}
// final class ServiceHistoryDone extends ServiceHistoryState {
//   final ServiceHistoryModel serviceHistoryModel;
//   ServiceHistoryDone(this.serviceHistoryModel);
// }
// final class ServiceHistoryIssue extends ServiceHistoryState {}
//
// final class ServiceHistoryUpdated extends ServiceHistoryState {
//   final bool isButtonVal0;
//   final bool isButtonVal1;
//   final bool isButtonVal2;
//   ServiceHistoryUpdated({
//     required this.isButtonVal0,
//     required this.isButtonVal1,
//     required this.isButtonVal2,
//   });
// }
