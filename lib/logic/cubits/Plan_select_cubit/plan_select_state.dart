part of 'plan_select_cubit.dart';

@immutable
// sealed class PlanSelectState {}
// final class PlanSelectInitial extends PlanSelectState {}


// plan_selection_state.dart

class PlanSelectionState {
  final int? selectedIndex;

  const PlanSelectionState({this.selectedIndex});

  PlanSelectionState copyWith({int? selectedIndex}) {
    return PlanSelectionState(selectedIndex: selectedIndex ?? this.selectedIndex);
  }
}
