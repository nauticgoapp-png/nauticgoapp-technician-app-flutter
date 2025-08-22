import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'package:technician/network_manager/auth_device_data.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';

import 'logout_state.dart';


class LogoutCubit extends Cubit<LogoutState> {
  LogoutCubit() : super(LogoutInitial());


  logoutApiCalling() async {

    if(!await isNetworkAvailable()){
    toastMessage(AppString.connectYourInternet);
    }else{

    emit(LogoutLoading());
    var params = json.encode({"deviceId": StorageHelper().getDeviceId()??''});

    ClientRequest.logoutApi(params).then((value) async {
        emit(LogoutLoaded());
        StorageHelper().clear();
        await UserAuthenticationApis().getId();
        toastMessage(value.message??"");
    }).onError((error, stackTrace) async {
      StorageHelper().clear();
      await UserAuthenticationApis().getId();
      emit(LogoutError());
    });


    }
  }


}
