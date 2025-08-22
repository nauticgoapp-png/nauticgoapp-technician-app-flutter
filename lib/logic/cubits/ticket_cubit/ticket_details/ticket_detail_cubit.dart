import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technician/model/ticket_model/assign_ticket_detail_model.dart';
import 'package:technician/network_manager/client_service.dart';
part 'ticket_detail_state.dart';

class TicketDetailCubit extends Cubit<TicketDetailState> {
  TicketDetailCubit() : super(TicketDetailInitial());

  ticketDetailCaller ({String? ticketId}) {
    emit(TicketDetailWaiting());
    ClientRequest.assignedTicketDetailsModule(ticketId: ticketId??'').then((value){emit(TicketDetailSuccess(value));}).onError((error, stackTrace)
    {emit(TicketDetailError());});
  }


}
