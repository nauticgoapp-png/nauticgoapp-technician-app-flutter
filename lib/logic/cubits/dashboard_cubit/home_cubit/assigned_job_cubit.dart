import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'package:technician/model/home_model/assign_job_model.dart';
import 'package:technician/network_manager/rest_client.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';

part 'assigned_job_state.dart';

class AssignedJobCubit extends Cubit<AssignedJobState> {
  AssignedJobCubit() : super(AssignedJobInitial());


  Future<void> fetchHomeAssignJob() async {
    if(!await isNetworkAvailable()){
      toastMessage(AppString.connectYourInternet);
    }else{
      emit(AssignedJobLoading());
      await ClientRequest.assignedJobModule(limit: '1',page: '1').then((value){
        emit(AssignedJobSuccess(value));
      }).onError((error, stackTrace){
        emit(AssignedJobError());
      });
    }


  }

}
