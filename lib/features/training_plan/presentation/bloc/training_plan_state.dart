part of 'training_plan_bloc.dart';

enum TrainingPlanStatus { initial, loading, loaded, empty, generating, error }

final class TrainingPlanState extends Equatable {
  const TrainingPlanState({
    this.status = TrainingPlanStatus.initial,
    this.activePlan,
    this.days = const [],
    this.selectedDayIndex = 0,
    this.dayExercises = const [],
    this.completedDayIds = const {},
    this.errorMessage,
  });

  final TrainingPlanStatus status;
  final TrainingPlan? activePlan;
  final List<PlanDay> days;
  final int selectedDayIndex;
  final List<PlanExerciseWithDetails> dayExercises;
  final Set<int> completedDayIds;
  final String? errorMessage;

  PlanDay? get selectedDay => days.isNotEmpty ? days[selectedDayIndex] : null;

  bool isDayCompleted(int dayId) => completedDayIds.contains(dayId);

  int get completedDaysCount => completedDayIds.length;

  bool get isWeekComplete =>
      days.isNotEmpty && days.every((d) => completedDayIds.contains(d.id));

  TrainingPlanState copyWith({
    TrainingPlanStatus? status,
    TrainingPlan? activePlan,
    List<PlanDay>? days,
    int? selectedDayIndex,
    List<PlanExerciseWithDetails>? dayExercises,
    Set<int>? completedDayIds,
    String? errorMessage,
  }) {
    return TrainingPlanState(
      status: status ?? this.status,
      activePlan: activePlan ?? this.activePlan,
      days: days ?? this.days,
      selectedDayIndex: selectedDayIndex ?? this.selectedDayIndex,
      dayExercises: dayExercises ?? this.dayExercises,
      completedDayIds: completedDayIds ?? this.completedDayIds,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    activePlan,
    days,
    selectedDayIndex,
    dayExercises,
    completedDayIds,
    errorMessage,
  ];
}
