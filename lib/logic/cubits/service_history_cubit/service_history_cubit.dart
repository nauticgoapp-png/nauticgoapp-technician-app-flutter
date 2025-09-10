import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/setting_model/service_history.dart';
import 'package:technician/network_manager/client_service.dart';
part 'service_history_state.dart';


class ServiceHistoryCubit extends Cubit<ServiceHistoryState> {
  ServiceHistoryCubit() : super(ServiceHistoryLoading());

  ServiceHistoryModel? _fullData;
  int _selectedIndex = 0; // 0=Completed, 1=Cancelled, 2=Reopened

  void fetchList() async {
    emit(ServiceHistoryLoading());
    try {
      final val = await ClientRequest.serviceHistoryModule();
      _fullData = val;
      _applyFilter(); // emit filtered list
    } catch (e) {
      emit(ServiceHistoryIssue());
    }
  }

  void selectButton(int index) {
    _selectedIndex = index;
    _applyFilter();
  }

  void _applyFilter() {
    if (_fullData == null) return;

    final allTickets = _fullData!.data?.tickets ?? [];
    List<Tickets> filteredTickets = [];

    if (_selectedIndex == 0) {
      filteredTickets =
          allTickets.where((t) => t.status?.toLowerCase() == "completed").toList();
    } else if (_selectedIndex == 1) {
      filteredTickets =
          allTickets.where((t) => t.status?.toLowerCase() == "cancelled").toList();
    } else if (_selectedIndex == 2) {
      filteredTickets = allTickets.where((t) => t.status?.toLowerCase() == "reopened").toList();
    } else if (_selectedIndex == 3) {
      filteredTickets = allTickets.where((t) => t.status?.toLowerCase() == "assigned").toList();
    }

    emit(ServiceHistoryDone(
      tickets: filteredTickets,
      selectedIndex: _selectedIndex,
    ));
  }
}


// class ServiceHistoryCubit extends Cubit<ServiceHistoryState> {
//   ServiceHistoryCubit() : super(ServiceHistoryUpdated(isButtonVal0: true, isButtonVal1: false, isButtonVal2: false));
//
//   void selectButton(int index) {
//     emit(ServiceHistoryUpdated(
//       isButtonVal0: index == 0,
//       isButtonVal1: index == 1,
//       isButtonVal2: index == 2,
//     ));
//   }
//
//   fetchList(){
//     emit(ServiceHistoryLoading());
//     ClientRequest.serviceHistoryModule().then((val){
//       emit(ServiceHistoryDone(val));
//     }).onError((error, stackTrace){
//       emit(ServiceHistoryIssue());
//     });
//   }
//
// }
