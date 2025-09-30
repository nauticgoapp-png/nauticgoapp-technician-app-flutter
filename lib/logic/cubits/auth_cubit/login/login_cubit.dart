import 'dart:convert';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/widget/user_dialog.dart';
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

  bool rememberMe = false;
  String? _currentEmail;
  String? _currentPassword;

  void toggleRememberMe() {
    rememberMe = !rememberMe;
    emit(ToggleUpdate(rememberMe));
  }

  loginApi({
    required BuildContext context,
    required String email,
    required String password,
    bool forceLogout = false,
  }) async {
    _currentEmail = email;
    _currentPassword = password;

    emit(LoginLoading());
    if (!await isNetworkAvailable()) {
      navigatorKey.currentContext?.showCustomSnackBar("please check internet connection.");
    } else {
      var fcmToken = await PushNotification().getDeviceToken();
      var params = json.encode({
        "email": email ?? '',
        "password": password ?? '',
        "deviceType": Platform.isIOS ? 'ios' : 'android',
        "deviceId": StorageHelper().getDeviceId(),
        "devicePushToken": fcmToken ?? "text"
       });
       ClientRequest.loginApi(reqBody: params).then((response) {
        if(response.data?.activeSessionCount != null){
          if (response.data?.activeSessionCount > 0 && !forceLogout) {
            showLoginConfirmationDialog(context: context,
                onYesPressed: () {
                  ClientRequest.loginApi(reqBody: json.encode({
                    "email": _currentEmail ?? '',
                    "password": _currentPassword ?? '',
                    "deviceType": Platform.isIOS ? 'ios' : 'android',
                    "deviceId": StorageHelper().getDeviceId(),
                    "devicePushToken": fcmToken ?? "text",
                    "forceLogout": true,
                  })).then((response) {
                    StorageHelper().setUserBearerToken(response.data?.accessToken ?? "");
                    StorageHelper().setUserRefreshToken(response.data?.refreshToken ?? "");
                    StorageHelper().setUserId(response.data?.userInfo?.sId ?? "");
                    StorageHelper().setUserEmail(response.data?.userInfo?.email ?? "");
                    StorageHelper().setIsLogin();
                    context.go(RoutePath.homePage);
                    toastMessage(response.message ?? '');
                    emit(LoginLoaded(response));
                  }).onError((error, stackTrace) {
                    emit(LoginError());
                  });

                });
          }
        }
        else {
          StorageHelper().setUserBearerToken(response.data?.accessToken ?? "");
          StorageHelper().setUserRefreshToken(response.data?.refreshToken ?? "");
          StorageHelper().setUserId(response.data?.userInfo?.sId ?? "");
          StorageHelper().setUserEmail(response.data?.userInfo?.email ?? "");
          StorageHelper().setIsLogin();
          context.go(RoutePath.homePage);
          toastMessage(response.message ?? '');
        }
        emit(LoginLoaded(response));
      }).onError((error, stackTrace) {
        emit(LoginError());
      });
    }
  }
}


