part of 'availablity_cubit.dart';

@immutable
sealed class AvailablityState {}

final class AvailablityInitial extends AvailablityState {}
class AvailablityUpdated extends AvailablityState {
  final List<Map<String, dynamic>> updatedList;

  AvailablityUpdated(this.updatedList);
}
final class AvailablityWaiting extends AvailablityState {}
final class AvailablitySuccess extends AvailablityState {
  final AvailabilityModel? responseData;
  AvailablitySuccess(this.responseData);
}
final class AvailablityError extends AvailablityState {}

