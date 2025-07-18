import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';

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


  int value = 0;

  void radioSet(int index) {
    value = index;
    emit(ServiceStatusLoaded(index));
  }
}
