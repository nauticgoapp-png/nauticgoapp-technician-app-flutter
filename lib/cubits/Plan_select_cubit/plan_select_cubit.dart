import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'plan_select_state.dart';

class PlanSelectionCubit extends Cubit<PlanSelectionState> {
  PlanSelectionCubit() : super(const PlanSelectionState());

  void selectPlan(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
}



// class PlanSelectCubit extends Cubit<int?> {
//   PlanSelectCubit() : super(null);
//
// // class PlanSelectCubit extends Cubit<PlanSelectState> {
// //
// //   PlanSelectCubit() : super(PlanSelectInitial());
//
//
//   void selectPlan(int index) {
//     emit(index);
//   }
// }
