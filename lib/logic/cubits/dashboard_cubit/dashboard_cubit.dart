import 'package:technician/utils/export_files.dart';
part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit() : super(DashboardIndexChanged(0));

  // void initializeSwitch(bool value) {
  //   emit(DashboardIndexChanged(selectedIndex, isSwitchOn: value));
  // }


  int get selectedIndex {
    if (state is DashboardIndexChanged) {
      return (state as DashboardIndexChanged).selectedIndex;
    }
    return 0;
  }

  bool get isSwitchOn => state is DashboardIndexChanged ? (state as DashboardIndexChanged).isSwitchOn : false;

  void updateSelectedIndex(int index) {
    emit(DashboardIndexChanged(index, isSwitchOn: isSwitchOn));
  }

  void toggleSwitch(bool value) {
    emit(DashboardIndexChanged(selectedIndex, isSwitchOn: value));
  }
}
