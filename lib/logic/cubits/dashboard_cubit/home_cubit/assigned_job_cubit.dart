import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
 import 'package:technician/model/home_model/assign_job_model.dart';
import 'package:technician/model/home_model/assign_sos_model.dart';
import 'package:technician/network_manager/client_service.dart';

part 'assigned_job_state.dart';

class AssignedJobCubit extends Cubit<AssignedJobState> {
  AssignedJobCubit() : super(AssignedJobInitial());


  Future<void> fetchHomeAssignJob() async {
    emit(AssignedJobLoading());
      await ClientRequest.assignedJobModule().then((value){
        emit(AssignedJobSuccess(value));
      }).onError((error, stackTrace){
        emit(AssignedJobError());
      });
  }


  Future<void> fetchHomeAssignSos() async {
    emit(AssignedSosLoading());
      await ClientRequest.assignedSosModule().then((value){
        emit(AssignedSosDone(value));
      }).onError((error, stackTrace){
        emit(AssignedSosIssue());
      });
  }

}
