part of 'workout_session_bloc.dart';

enum WorkoutStatus { idle, loading, active, resting, completed, error }

final class WorkoutSessionState extends Equatable {
  const WorkoutSessionState({
    this.status = WorkoutStatus.idle,
    this.sessionId,
    this.planDayId,
    this.exercises = const [],
    this.currentExerciseIndex = 0,
    this.restSecondsRemaining = 0,
    this.startTime,
    this.elapsedSeconds = 0,
    this.errorMessage,
    this.xpEarned = 0,
    this.leveledUp = false,
    this.newLevel = 0,
    this.estimatedCalories = 0,
    this.setTimerRunning = false,
    this.setTimerExerciseIndex = 0,
    this.setTimerSetIndex = 0,
    this.setTimerSecondsRemaining = 0,
  });

  final WorkoutStatus status;
  final int? sessionId;
  final int? planDayId;
  final List<WorkoutExerciseEntry> exercises;
  final int currentExerciseIndex;
  final int restSecondsRemaining;
  final DateTime? startTime;
  final int elapsedSeconds;
  final String? errorMessage;
  final int xpEarned;
  final bool leveledUp;
  final int newLevel;
  final int estimatedCalories;
  final bool setTimerRunning;
  final int setTimerExerciseIndex;
  final int setTimerSetIndex;
  final int setTimerSecondsRemaining;

  WorkoutExerciseEntry? get currentExercise =>
      exercises.isNotEmpty ? exercises[currentExerciseIndex] : null;

  int get totalSets => exercises.fold(0, (sum, e) => sum + e.plannedSets);

  int get completedSets => exercises.fold(0, (sum, e) => sum + e.completedSets);

  bool get allComplete => exercises.every((e) => e.allSetsComplete);

  String get elapsedFormatted {
    final minutes = elapsedSeconds ~/ 60;
    final seconds = elapsedSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  WorkoutSessionState copyWith({
    WorkoutStatus? status,
    int? sessionId,
    int? planDayId,
    List<WorkoutExerciseEntry>? exercises,
    int? currentExerciseIndex,
    int? restSecondsRemaining,
    DateTime? startTime,
    int? elapsedSeconds,
    String? errorMessage,
    int? xpEarned,
    bool? leveledUp,
    int? newLevel,
    int? estimatedCalories,
    bool? setTimerRunning,
    int? setTimerExerciseIndex,
    int? setTimerSetIndex,
    int? setTimerSecondsRemaining,
  }) {
    return WorkoutSessionState(
      status: status ?? this.status,
      sessionId: sessionId ?? this.sessionId,
      planDayId: planDayId ?? this.planDayId,
      exercises: exercises ?? this.exercises,
      currentExerciseIndex: currentExerciseIndex ?? this.currentExerciseIndex,
      restSecondsRemaining: restSecondsRemaining ?? this.restSecondsRemaining,
      startTime: startTime ?? this.startTime,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      errorMessage: errorMessage ?? this.errorMessage,
      xpEarned: xpEarned ?? this.xpEarned,
      leveledUp: leveledUp ?? this.leveledUp,
      newLevel: newLevel ?? this.newLevel,
      estimatedCalories: estimatedCalories ?? this.estimatedCalories,
      setTimerRunning: setTimerRunning ?? this.setTimerRunning,
      setTimerExerciseIndex:
          setTimerExerciseIndex ?? this.setTimerExerciseIndex,
      setTimerSetIndex: setTimerSetIndex ?? this.setTimerSetIndex,
      setTimerSecondsRemaining:
          setTimerSecondsRemaining ?? this.setTimerSecondsRemaining,
    );
  }

  @override
  List<Object?> get props => [
    status,
    sessionId,
    planDayId,
    exercises,
    currentExerciseIndex,
    restSecondsRemaining,
    startTime,
    elapsedSeconds,
    errorMessage,
    xpEarned,
    leveledUp,
    newLevel,
    estimatedCalories,
    setTimerRunning,
    setTimerExerciseIndex,
    setTimerSetIndex,
    setTimerSecondsRemaining,
  ];
}
