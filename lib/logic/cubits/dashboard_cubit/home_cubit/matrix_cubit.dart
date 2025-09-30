import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
 import 'package:technician/config/helper/storage_helper.dart';
 import 'package:technician/network_manager/client_service.dart';
import 'package:technician/services/app_session/session_helper.dart';
import 'package:technician/services/app_session/token_helper.dart';
import 'matrix_state.dart';

class MatrixCubit extends Cubit<MatrixState> {
  MatrixCubit() : super(MatrixInitial());

  fetchHomeMatrix(BuildContext context) async {
    if (JwtHelper.isExpired(StorageHelper().getUserBearerToken())) {
      SessionHandler.showExpiryDialog(context);
      return {};
    }else {
      emit(MatrixLoading());
      await ClientRequest.dashboardMatrixModule().then((value){
        emit(MatrixSuccess(value));
      }).onError((error, stackTrace){
        emit(MatrixError());
      });
    }

    }


  // }

}
