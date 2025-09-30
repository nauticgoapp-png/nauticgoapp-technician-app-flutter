import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/setting_model/availblity_model.dart';
import 'package:technician/network_manager/client_service.dart';

part 'availablity_state.dart';

class AvailablityCubit extends Cubit<AvailablityState> {
  AvailablityCubit() : super(AvailablityInitial());


  bool checkValue = false;


  void updateAvailability(int index, bool? newValue) {
    // if (newValue != null) {
      // isAvailableList[index]['check_value'] = newValue;
      // emit(AvailablityUpdated(List.from(isAvailableList)));

    // }
  }

  fetchProfileAvailablity(){
    emit(AvailablityWaiting());
    ClientRequest.availableProfileModule().then((response){
      emit(AvailablitySuccess(response));
    }).onError((err, stackTrace){
      emit(AvailablityError());
    });

  }



}
