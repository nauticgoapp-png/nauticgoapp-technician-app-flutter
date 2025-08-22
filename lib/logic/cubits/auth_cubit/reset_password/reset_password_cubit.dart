import 'dart:convert';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';
import 'package:technician/utils/export_files.dart';
part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit() : super(ResetPasswordInitial());

  resetPasswordApiCall ({required BuildContext context, required String password, required String confirmPassword}) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{

      emit(ResetPasswordLoading());
      // var params = json.encode({"deviceId": StorageHelper().getDeviceId()??''});
      var params = json.encode({"password": password.toString()??''});

      ClientRequest.resetPasswordApi(params).then((value){
        emit(ResetPasswordLoaded());
        StorageHelper().clear();
        toastMessage(value.message??"");
      }).onError((error, stackTrace){
        emit(ResetPasswordError());
      });

    }
  }

}
