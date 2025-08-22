import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/utils/toast_message.dart';
part 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(ChangePasswordInitial());

  changePasswordApiCall ({required BuildContext context,
    TextEditingController? oldPasswordController,
    TextEditingController? newPasswordController}) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(ChangePasswordWaiting());
      var params = json.encode({
        "oldPassword": oldPasswordController?.text.toString()??'',
        "newPassword": newPasswordController?.text.toString()??''
      });
      ClientRequest.changePasswordApi(params).then((value){
        emit(ChangePasswordDone());
        toastMessage(value['message']??"");
        context.pop();
      }).onError((error, stackTrace){
        emit(ChangePasswordError());
      });

    }
  }


}
