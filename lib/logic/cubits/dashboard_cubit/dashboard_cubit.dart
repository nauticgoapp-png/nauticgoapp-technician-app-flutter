import 'dart:convert';

import 'package:technician/network_manager/client_service.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/utils/toast_message.dart';
part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit() : super(DashboardIndexChanged(0));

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


  // -- get api here

  fetchProfileAvailablity(){
     ClientRequest.availableProfileModule().then((response){
       final available = (response.data?.availability) ?? false;
      emit(DashboardIndexChanged(0, isSwitchOn: available));
     }).onError((err, stackTrace){});

  }


  availablityStatus({required BuildContext context, paramsObject}) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      var params =  json.encode(paramsObject);
      ClientRequest.availableStatusModule(body: params).then((value){
        emit(AvailablityStatusDone(value));
        final available = (value['data']?['availability'] as bool?) ?? false;
        emit(DashboardIndexChanged(0, isSwitchOn: available));
      }).onError((error, stack){
        emit(AvailablityStatusIssue());
      });
    }
  }

}



//        toggleSwitch(value['data']['availability']??false);