part of 'service_history_cubit.dart';

@immutable
sealed class ServiceHistoryState {}

final class ServiceHistoryInitial extends ServiceHistoryState {}

final class ServiceHistoryUpdated extends ServiceHistoryState {
  final bool isButtonVal0;
  final bool isButtonVal1;
  final bool isButtonVal2;
  ServiceHistoryUpdated({
    required this.isButtonVal0,
    required this.isButtonVal1,
    required this.isButtonVal2,
  });
}
