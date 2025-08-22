import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/route/route_paths.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';
part 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit() : super(ForgotPasswordInitial());

  forgotPassword (String email, BuildContext context) async {
    

    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(ForgotPasswordLoading());

      var params = json.encode({"email":email});
      ClientRequest.forgotPasswordApi(params).then((value){
        emit(ForgotPasswordLoaded());
        toastMessage(value['message']??"");
        StorageHelper().setResetPasswordToken(value['data']['resetPasswordToken']);
        context.pushNamed(RoutePath.verificationEmailScreen,queryParameters:  {"email": email, "type": value['data']['type'].toString()??'register'});


      }).onError((error, stackTrace){
        emit(ForgotPasswordError());
      });
    }
  }
}
