import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:meta/meta.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/route/route_paths.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';

part 'ticket_accept_declined_state.dart';

class TicketAcceptDeclinedCubit extends Cubit<TicketAcceptDeclinedState> {
  TicketAcceptDeclinedCubit() : super(TicketAcceptDeclinedInitial());

  acceptAndDeclinedModule({required BuildContext context, String? id,objectValue}) async {
    emit(TicketAcceptDeclinedWaiting());
    if (!await isNetworkAvailable()) {toastMessage(AppString.connectYourInternet);}
    else {
      var param = jsonEncode(objectValue);
      ClientRequest.rejectModule(ticketId: id, body: param).then((res) {
        if(objectValue['isAccepted'] == true){
          context.pushReplacementNamed(
            RoutePath.serviceStatusScreen,
            queryParameters: {"ticketId": id},
          );
        }
          emit(TicketAcceptDeclinedDone());
      }).onError((err, tree) {
        emit(TicketAcceptDeclinedIssue());
      });
    }
  }

}
