import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';

import 'matrix_state.dart';

class MatrixCubit extends Cubit<MatrixState> {
  MatrixCubit() : super(MatrixInitial());

  Future<void> fetchHomeMatrix() async {
    // if(!await isNetworkAvailable()){
    //   toastMessage(AppString.connectYourInternet);
    // }else{
      emit(MatrixLoading());
      await ClientRequest.dashboardMatrixModule().then((value){
        emit(MatrixSuccess(value));
      }).onError((error, stackTrace){
        emit(MatrixError());
      });
    }


  // }

}
