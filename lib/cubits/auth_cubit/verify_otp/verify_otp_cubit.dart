import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/network_manager/rest_client.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';
import '../../../utils/export_files.dart';
part 'verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  VerifyOtpCubit() : super(VerifyOtpInitial());

  verifyOtp ({required BuildContext context,
    String? type,
    String? email,
    int? otp}) async {
    

    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(VerifyOtpLoading());

      // String fcmToken = await PushNotification().getDeviceToken();

var param = json.encode({
  "resetPasswordToken": StorageHelper().getResetPasswordToken(),
  "otp":otp,
  "type": 'reset'
});


      ClientRequest.verifyOtp(param).then((value){

        emit(VerifyOtpLoaded());
        StorageHelper().setUserBearerToken(value.data?.accessToken??"");
        StorageHelper().setUserRefreshToken(value.data?.refreshToken??"");
        StorageHelper().setUserId(value.data?.userId??"");
        StorageHelper().setIsLogin();

        // if(type == 'sign_up_page'){
        //   context.pushReplacementNamed(RoutePath.personalInfoScreen);
        // }else {
          context.pushReplacementNamed(RoutePath.recoverPasswordScreen,queryParameters: {"email": email});
        // }


        // if (isForgot == true){
        // //   // context.go(RoutePath.profile);
        // //   // Navigator.pushReplacementNamed(context, RouteName.resetPassword, arguments: {"data": "email"});
        // }
        // else if (type == 'sign_up_page'){context.pushReplacementNamed(RoutePath.home);}
        // else if(){}

        // else {
        //   if(StorageHelper().getResetPasswordToken() != null && StorageHelper().getResetPasswordToken().isNotEmpty){
        //     context.pushReplacementNamed(RoutePath.recoverPasswordScreen,queryParameters: {"email": email});
        //   }
        //   else{
        //     context.pushReplacementNamed(RoutePath.personalInfoScreen);
        //   }
        // }
      }).onError((error, stackTrace){
        emit(VerifyOtpError());
      });
    }
  }
}
