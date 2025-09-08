import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technician/model/setting_model/notitfication_prefrace_model.dart';
import 'package:technician/network_manager/client_service.dart';

part 'pref_notification_state.dart';

class PrefNotificationCubit extends Cubit<PrefNotificationState> {
  PrefNotificationCubit() : super(PrefNotificationInitial());
  getPrefModule(){
    emit(PrefNotificationLoading());
    ClientRequest.notificationPrefrenceModule().then((response){emit(PrefNotificationDone(response));}).onError((valIssue, stack){
      emit(PrefNotificationIssue());
    });
  }
  putPrefModule({preferences}){
    emit(PrefSubLoading());
    var param = json.encode({"preferences": preferences});
    ClientRequest.prefrenceSubmitModule(body:param).then((response){
      emit(PrefSubDone(response));    getPrefModule();}).onError((valIssue, stack){
      emit(PrefSubIssue());
    });
  }




}
