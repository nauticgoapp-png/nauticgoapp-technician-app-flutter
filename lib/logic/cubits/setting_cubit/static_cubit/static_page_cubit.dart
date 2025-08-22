

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'package:technician/model/setting_model/static_page_model.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';

part 'static_page_state.dart';

class StaticPageCubit extends Cubit<StaticPageState> {
  StaticPageCubit() : super(StaticPageInitial());

var contentData = '';

  Future<void> fetchStaticPageApi({String? pageType}) async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(StaticPageLoading());
          await ClientRequest.staticPageApi(type: pageType??'privacy').then((value){
            contentData = value.data?.pageContent?.first.contentHTML??'';
            emit(StaticPageLoaded(value));
          }).onError((error, stackTrace){
            emit(StaticPageError());
          });
      }


  }
}
