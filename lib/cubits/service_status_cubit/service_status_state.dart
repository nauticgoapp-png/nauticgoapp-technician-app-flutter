part of 'service_status_cubit.dart';

@immutable
sealed class ServiceStatusState {}

final class ServiceStatusInitial extends ServiceStatusState {}
final class ServiceStatusLoading extends ServiceStatusState {}
final class ServiceStatusLoaded extends ServiceStatusState {
  final int selectedIndex;
  ServiceStatusLoaded(this.selectedIndex);
}
final class ServiceStatusError extends ServiceStatusState {}

