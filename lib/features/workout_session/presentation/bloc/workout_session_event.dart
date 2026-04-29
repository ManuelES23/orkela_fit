part of 'workout_session_bloc.dart';

sealed class WorkoutSessionEvent {
  const WorkoutSessionEvent();
}

final class WorkoutSessionStarted extends WorkoutSessionEvent {
  const WorkoutSessionStarted({required this.planDayId});
  final int planDayId;
}

final class WorkoutSetCompleted extends WorkoutSessionEvent {
  const WorkoutSetCompleted({
    required this.exerciseIndex,
    required this.setIndex,
  });
  final int exerciseIndex;
  final int setIndex;
}

final class WorkoutSetRepsChanged extends WorkoutSessionEvent {
  const WorkoutSetRepsChanged({
    required this.exerciseIndex,
    required this.setIndex,
    required this.reps,
  });
  final int exerciseIndex;
  final int setIndex;
  final int reps;
}

final class WorkoutSetWeightChanged extends WorkoutSessionEvent {
  const WorkoutSetWeightChanged({
    required this.exerciseIndex,
    required this.setIndex,
    required this.weight,
  });
  final int exerciseIndex;
  final int setIndex;
  final double weight;
}

final class WorkoutExerciseSelected extends WorkoutSessionEvent {
  const WorkoutExerciseSelected({required this.index});
  final int index;
}

final class WorkoutRestTimerStarted extends WorkoutSessionEvent {
  const WorkoutRestTimerStarted({required this.seconds});
  final int seconds;
}

final class WorkoutRestTimerTick extends WorkoutSessionEvent {
  const WorkoutRestTimerTick();
}

final class WorkoutRestTimerSkipped extends WorkoutSessionEvent {
  const WorkoutRestTimerSkipped();
}

final class WorkoutSessionFinished extends WorkoutSessionEvent {
  const WorkoutSessionFinished();
}

final class WorkoutElapsedTick extends WorkoutSessionEvent {
  const WorkoutElapsedTick();
}

final class WorkoutSessionReset extends WorkoutSessionEvent {
  const WorkoutSessionReset();
}

final class WorkoutSetTimerStarted extends WorkoutSessionEvent {
  const WorkoutSetTimerStarted({
    required this.exerciseIndex,
    required this.setIndex,
  });
  final int exerciseIndex;
  final int setIndex;
}

final class WorkoutSetTimerTick extends WorkoutSessionEvent {
  const WorkoutSetTimerTick();
}

final class WorkoutSetTimerStopped extends WorkoutSessionEvent {
  const WorkoutSetTimerStopped();
}
