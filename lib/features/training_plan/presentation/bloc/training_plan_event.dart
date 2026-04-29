part of 'training_plan_bloc.dart';

sealed class TrainingPlanEvent {
  const TrainingPlanEvent();
}

final class TrainingPlanStarted extends TrainingPlanEvent {
  const TrainingPlanStarted();
}

final class TrainingPlanGenerated extends TrainingPlanEvent {
  const TrainingPlanGenerated();
}

final class TrainingPlanDaySelected extends TrainingPlanEvent {
  const TrainingPlanDaySelected({required this.planId, required this.dayIndex});

  final int planId;
  final int dayIndex;
}

final class TrainingPlanExerciseAdded extends TrainingPlanEvent {
  const TrainingPlanExerciseAdded({
    required this.planDayId,
    required this.exerciseId,
    required this.sets,
    required this.reps,
    required this.restSeconds,
    this.durationSeconds = 0,
  });

  final int planDayId;
  final int exerciseId;
  final int sets;
  final int reps;
  final int restSeconds;
  final int durationSeconds;
}

final class TrainingPlanExerciseRemoved extends TrainingPlanEvent {
  const TrainingPlanExerciseRemoved({required this.planExerciseId});

  final int planExerciseId;
}

final class TrainingPlanExerciseSwapped extends TrainingPlanEvent {
  const TrainingPlanExerciseSwapped({required this.planExerciseId});

  final int planExerciseId;
}

final class TrainingPlanRefreshed extends TrainingPlanEvent {
  const TrainingPlanRefreshed();
}

final class TrainingPlanWeekCompleted extends TrainingPlanEvent {
  const TrainingPlanWeekCompleted();
}
