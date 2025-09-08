import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/setting_model/notification_log_model/notification_log_model.dart';
import 'package:technician/network_manager/client_service.dart';

part 'notification_log_state.dart';

class NotificationLogCubit extends Cubit<NotificationLogState> {
  NotificationLogCubit() : super(NotificationLogInitial());

  notificationLog(){
    emit(NotificationLogWait());
    ClientRequest.notificationLogModule().then((res){
      emit(NotificationLogDone(res));
    }).onError((valError, tree){
      emit(NotificationLogIssue());
    });
  }

}
