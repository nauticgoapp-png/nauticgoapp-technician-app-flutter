import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/ticket_model/status_model.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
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
      emit(ServiceStatusLoaded(
        response: response,
        selectedIndex: 0,
        // eta: response.data?.eta?.toString(),
        // diagnosisNotes: response.data?.diagnosisNote?.toString(),
      ));
    }).onError((err, stackTrace){
      emit(statusError());
    });
  }

  int value = 0;
  String? selectedValue = '';
  radioSet(int index) {
    if (state is ServiceStatusLoaded) {
      final currentState = state as ServiceStatusLoaded;
      emit(currentState.copyWith(selectedIndex: index));
    }
  }
  // fetchStatus({String? sid}){
  //   emit(statusWaiting());
  //   ClientRequest.serviceStatusModule(sid).then((response){
  //     print("data----->${response}");
  //     emit(statusSuccess(response));
  //   }).onError((err, stackTrace){
  //     emit(statusError());
  //   });
  //
  // }
  //
  //

  //
  // void radioSet(int index) {
  //   if (state is statusRadioSuccess) {
  //     final current = state as statusRadioSuccess;
  //     emit(current.copyWith(selectedIndex: index));
  //   }
  // }

  //- ---------




  final FocusNode attachmentFocusNode = FocusNode();

  String? selectedLength;
  String? selectedName;
  String? selectedCat;


  Future<File> copyToAppDirectory(File file) async {
    final directory = await getApplicationDocumentsDirectory();
    final newPath = '${directory.path}/${basename(file.path)}';
    return await file.copy(newPath);
  }

}