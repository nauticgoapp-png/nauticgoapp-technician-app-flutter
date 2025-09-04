part of 'dashboard_cubit.dart';

@immutable
abstract class DashboardState {}

class DashboardInitial extends DashboardState {}




class DashboardIndexChanged extends DashboardState {
  final int selectedIndex;
  final bool isSwitchOn;
  DashboardIndexChanged(this.selectedIndex, {this.isSwitchOn = false});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DashboardIndexChanged &&
        other.selectedIndex == selectedIndex &&
        other.isSwitchOn == isSwitchOn;
  }

  @override
  int get hashCode => selectedIndex.hashCode ^ isSwitchOn.hashCode;
}



final class AvailablityStatusInitial extends DashboardState {}
final class AvailablityStatusLoading extends DashboardState {}
final class AvailablityStatusDone extends DashboardState {
  final dynamic responseData;
  AvailablityStatusDone(this.responseData);
}
final class AvailablityStatusIssue extends DashboardState {}


