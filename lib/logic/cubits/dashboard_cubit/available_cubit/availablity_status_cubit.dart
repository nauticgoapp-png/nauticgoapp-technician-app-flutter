import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';

part 'availablity_status_state.dart';

class AvailablityStatusCubit extends Cubit<AvailablityStatusState> {
  AvailablityStatusCubit() : super(AvailablityStatusInitial());

  availablityStatus({params}) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
    ClientRequest.availableStatusModule(body: json.encode(params)).then((value){
      emit(AvailablityStatusDone(value));
    }).onError((error, stack){
      emit(AvailablityStatusIssue());
    });
  }
  }
}
