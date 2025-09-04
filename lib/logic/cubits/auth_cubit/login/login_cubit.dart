import 'dart:convert';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/main.dart';
import 'package:technician/model/auth_model/login_model.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/route/route_paths.dart';
import 'package:technician/services/push_notification/notification_service.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:technician/utils/toast_message.dart';

part 'login_state.dart';


class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  //
  // final TextEditingController emailController = TextEditingController();
  // final FocusNode emailFocusNode = FocusNode();
  // final TextEditingController passwordController = TextEditingController();
  // final FocusNode passwordFocusNode = FocusNode();


  bool rememberMe = false;

  void toggleRememberMe() {
    rememberMe = !rememberMe;
    emit(ToggleUpdate(rememberMe));
  }


  // final formKey = GlobalKey<FormState>();


  loginApi({required BuildContext context, email, pass})  async {
   var fcmToken = await PushNotification().getDeviceToken();
   emit(LoginLoading());
   if(!await isNetworkAvailable()){
      navigatorKey.currentContext?.showCustomSnackBar("please check internet connection.");
    }else{
      var params = json.encode({
        "email": email ?? '',
        "password": pass ?? '',
        "deviceType": Platform.isIOS ? 'ios' : 'android',
        "deviceId": StorageHelper().getDeviceId(),
        "devicePushToken": fcmToken ?? "text"
      });


        ClientRequest.loginApi(reqBody: params).then((response){
          // if(response.success == true){
            emit(LoginLoaded(response));
            StorageHelper().setUserBearerToken(response.data?.accessToken??"");
            StorageHelper().setUserRefreshToken(response.data?.refreshToken??"");
            StorageHelper().setUserId(response.data?.userInfo?.sId??"");
            StorageHelper().setIsLogin();
            context.go(RoutePath.homePage);
            toastMessage(response.message??'');
          // }
          // else{
          //   toastMessage(response.message??'');
          //   emit(LoginError());
          // }
        }).onError((error, stackTrace){
          emit(LoginError());
        });
      }
    }

}


