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
final class statusWaiting extends ServiceStatusState {}
final class statusSuccess extends ServiceStatusState {
  final StatusModel response;
  final int selectedIndex;

  statusSuccess(this.response, {this.selectedIndex = 0});

  statusSuccess copyWith({
    StatusModel? response,
    int? selectedIndex,
  }) {
    return statusSuccess(
      response ?? this.response,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}

final class statusError extends ServiceStatusState {}

