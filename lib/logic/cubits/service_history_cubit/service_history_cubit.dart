import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
part 'service_history_state.dart';

class ServiceHistoryCubit extends Cubit<ServiceHistoryState> {
  ServiceHistoryCubit() : super(ServiceHistoryUpdated(isButtonVal0: true, isButtonVal1: false, isButtonVal2: false));

  void selectButton(int index) {
    emit(ServiceHistoryUpdated(
      isButtonVal0: index == 0,
      isButtonVal1: index == 1,
      isButtonVal2: index == 2,
    ));
  }
}
