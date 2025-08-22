import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/ticket_model/status_model.dart';
import 'package:technician/network_manager/client_service.dart';

part 'service_status_state.dart';

class ServiceStatusCubit extends Cubit<ServiceStatusState> {
  ServiceStatusCubit() : super(ServiceStatusInitial());

  TextEditingController etaController = TextEditingController();
  TextEditingController diagnosisNotesController = TextEditingController();
  TextEditingController beforeController = TextEditingController();
  TextEditingController afterController = TextEditingController();
  FocusNode etaFocusNode = FocusNode();
  FocusNode diagnosisNotesFocusNode = FocusNode();
  FocusNode beforeFocusNode = FocusNode();
  FocusNode afterFocusNode = FocusNode();


  final form = GlobalKey<FormState>();


  fetchStatus({String? sid}){
    emit(statusWaiting());
    ClientRequest.serviceStatusModule(sid).then((response){
      emit(statusSuccess(response));
    }).onError((err, stackTrace){
      emit(statusError());
    });

  }


  int value = 0;

  void radioSet(int index) {
    if (state is statusSuccess) {
      final current = state as statusSuccess;
      emit(current.copyWith(selectedIndex: index));
    }
  }

}