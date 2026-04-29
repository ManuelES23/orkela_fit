import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../stats/domain/services/level_service.dart';
import '../../data/repositories/workout_session_repository.dart';

part 'workout_session_event.dart';
part 'workout_session_state.dart';

class WorkoutSessionBloc
    extends Bloc<WorkoutSessionEvent, WorkoutSessionState> {
  WorkoutSessionBloc({
    required WorkoutSessionRepository repository,
    required LevelService levelService,
  }) : _repository = repository,
       _levelService = levelService,
       super(const WorkoutSessionState()) {
    on<WorkoutSessionStarted>(_onStarted);
    on<WorkoutSetCompleted>(_onSetCompleted);
    on<WorkoutSetRepsChanged>(_onSetRepsChanged);
    on<WorkoutSetWeightChanged>(_onSetWeightChanged);
    on<WorkoutExerciseSelected>(_onExerciseSelected);
    on<WorkoutRestTimerStarted>(_onRestTimerStarted);
    on<WorkoutRestTimerTick>(_onRestTimerTick);
    on<WorkoutRestTimerSkipped>(_onRestTimerSkipped);
    on<WorkoutSessionFinished>(_onFinished);
    on<WorkoutElapsedTick>(_onElapsedTick);
    on<WorkoutSessionReset>(_onReset);
    on<WorkoutSetTimerStarted>(_onSetTimerStarted);
    on<WorkoutSetTimerTick>(_onSetTimerTick);
    on<WorkoutSetTimerStopped>(_onSetTimerStopped);
  }

  final WorkoutSessionRepository _repository;
  final LevelService _levelService;
  Timer? _restTimer;
  Timer? _elapsedTimer;
  Timer? _setTimer;

  @override
  Future<void> close() {
    _restTimer?.cancel();
    _elapsedTimer?.cancel();
    _setTimer?.cancel();
    return super.close();
  }

  Future<void> _onStarted(
    WorkoutSessionStarted event,
    Emitter<WorkoutSessionState> emit,
  ) async {
    emit(state.copyWith(status: WorkoutStatus.loading));
    try {
      final exercises = await _repository.buildExercisesFromPlanDay(
        event.planDayId,
      );
      final sessionId = await _repository.startSession(
        planDayId: event.planDayId,
      );

      _elapsedTimer?.cancel();
      _elapsedTimer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => add(const WorkoutElapsedTick()),
      );

      emit(
        state.copyWith(
          status: WorkoutStatus.active,
          sessionId: sessionId,
          planDayId: event.planDayId,
          exercises: exercises,
          currentExerciseIndex: 0,
          startTime: DateTime.now(),
          elapsedSeconds: 0,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: WorkoutStatus.error, errorMessage: e.toString()),
      );
    }
  }

  void _onElapsedTick(
    WorkoutElapsedTick event,
    Emitter<WorkoutSessionState> emit,
  ) {
    if (state.status == WorkoutStatus.active ||
        state.status == WorkoutStatus.resting) {
      emit(state.copyWith(elapsedSeconds: state.elapsedSeconds + 1));
    }
  }

  Future<void> _onSetCompleted(
    WorkoutSetCompleted event,
    Emitter<WorkoutSessionState> emit,
  ) async {
    final exercises = List<WorkoutExerciseEntry>.from(state.exercises);
    final entry = exercises[event.exerciseIndex];
    final setLog = entry.setLogs[event.setIndex];
    setLog.completed = true;

    // Stop set timer if it was running for this set
    _setTimer?.cancel();

    final loggedDuration =
        setLog.isTimeBased
            ? setLog.targetDurationSeconds - setLog.durationSecondsRemaining
            : 0;

    await _repository.logSet(
      sessionId: state.sessionId!,
      exerciseId: setLog.exerciseId,
      setNumber: setLog.setNumber,
      reps: setLog.reps,
      weight: setLog.weight,
      durationSeconds: loggedDuration,
    );

    emit(
      state.copyWith(
        exercises: exercises,
        setTimerRunning: false,
        setTimerSecondsRemaining: 0,
      ),
    );

    // Auto-start rest timer if not last set of last exercise
    final isLastSet = event.setIndex == entry.setLogs.length - 1;
    final isLastExercise = event.exerciseIndex == exercises.length - 1;

    if (!isLastSet || !isLastExercise) {
      add(WorkoutRestTimerStarted(seconds: entry.restSeconds));
    }

    // Auto-advance exercise if all sets done
    if (entry.allSetsComplete && !isLastExercise) {
      emit(state.copyWith(currentExerciseIndex: event.exerciseIndex + 1));
    }
  }

  void _onSetRepsChanged(
    WorkoutSetRepsChanged event,
    Emitter<WorkoutSessionState> emit,
  ) {
    final exercises = List<WorkoutExerciseEntry>.from(state.exercises);
    exercises[event.exerciseIndex].setLogs[event.setIndex].reps = event.reps;
    emit(state.copyWith(exercises: exercises));
  }

  void _onSetWeightChanged(
    WorkoutSetWeightChanged event,
    Emitter<WorkoutSessionState> emit,
  ) {
    final exercises = List<WorkoutExerciseEntry>.from(state.exercises);
    exercises[event.exerciseIndex].setLogs[event.setIndex].weight =
        event.weight;
    emit(state.copyWith(exercises: exercises));
  }

  void _onExerciseSelected(
    WorkoutExerciseSelected event,
    Emitter<WorkoutSessionState> emit,
  ) {
    emit(state.copyWith(currentExerciseIndex: event.index));
  }

  void _onRestTimerStarted(
    WorkoutRestTimerStarted event,
    Emitter<WorkoutSessionState> emit,
  ) {
    _restTimer?.cancel();
    emit(
      state.copyWith(
        status: WorkoutStatus.resting,
        restSecondsRemaining: event.seconds,
      ),
    );

    _restTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => add(const WorkoutRestTimerTick()),
    );
  }

  void _onRestTimerTick(
    WorkoutRestTimerTick event,
    Emitter<WorkoutSessionState> emit,
  ) {
    final remaining = state.restSecondsRemaining - 1;
    if (remaining <= 0) {
      _restTimer?.cancel();
      emit(
        state.copyWith(status: WorkoutStatus.active, restSecondsRemaining: 0),
      );
    } else {
      emit(state.copyWith(restSecondsRemaining: remaining));
    }
  }

  void _onRestTimerSkipped(
    WorkoutRestTimerSkipped event,
    Emitter<WorkoutSessionState> emit,
  ) {
    _restTimer?.cancel();
    emit(state.copyWith(status: WorkoutStatus.active, restSecondsRemaining: 0));
  }

  Future<void> _onFinished(
    WorkoutSessionFinished event,
    Emitter<WorkoutSessionState> emit,
  ) async {
    _restTimer?.cancel();
    _elapsedTimer?.cancel();
    try {
      await _repository.finishSession(state.sessionId!);

      // Award XP
      final totalSets = state.exercises.fold<int>(
        0,
        (sum, e) => sum + e.completedSets,
      );
      final durationMin = state.elapsedSeconds ~/ 60;
      final calories = durationMin * 6;
      final userId = await _repository.getSessionUserId(state.sessionId!);
      if (userId != null) {
        final streak = await _repository.getCurrentStreak();
        final result = await _levelService.awardWorkoutXp(
          userId: userId,
          durationMinutes: durationMin,
          setsCompleted: totalSets,
          currentStreak: streak,
        );
        emit(
          state.copyWith(
            status: WorkoutStatus.completed,
            xpEarned: result.xpEarned,
            leveledUp: result.leveledUp,
            newLevel: result.level.currentLevel,
            estimatedCalories: calories,
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: WorkoutStatus.completed,
            estimatedCalories: calories,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(status: WorkoutStatus.error, errorMessage: e.toString()),
      );
    }
  }

  void _onReset(WorkoutSessionReset event, Emitter<WorkoutSessionState> emit) {
    _restTimer?.cancel();
    _elapsedTimer?.cancel();
    _setTimer?.cancel();
    emit(const WorkoutSessionState());
  }

  void _onSetTimerStarted(
    WorkoutSetTimerStarted event,
    Emitter<WorkoutSessionState> emit,
  ) {
    _setTimer?.cancel();
    final exercises = List<WorkoutExerciseEntry>.from(state.exercises);
    final setLog = exercises[event.exerciseIndex].setLogs[event.setIndex];
    setLog.durationSecondsRemaining = setLog.targetDurationSeconds;

    emit(
      state.copyWith(
        exercises: exercises,
        setTimerRunning: true,
        setTimerExerciseIndex: event.exerciseIndex,
        setTimerSetIndex: event.setIndex,
        setTimerSecondsRemaining: setLog.targetDurationSeconds,
      ),
    );

    _setTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => add(const WorkoutSetTimerTick()),
    );
  }

  void _onSetTimerTick(
    WorkoutSetTimerTick event,
    Emitter<WorkoutSessionState> emit,
  ) {
    if (!state.setTimerRunning) return;

    final remaining = state.setTimerSecondsRemaining - 1;
    final exercises = List<WorkoutExerciseEntry>.from(state.exercises);
    final setLog =
        exercises[state.setTimerExerciseIndex].setLogs[state.setTimerSetIndex];
    setLog.durationSecondsRemaining = remaining;

    if (remaining <= 0) {
      _setTimer?.cancel();
      emit(
        state.copyWith(
          exercises: exercises,
          setTimerRunning: false,
          setTimerSecondsRemaining: 0,
        ),
      );
      // Auto-complete the set
      add(
        WorkoutSetCompleted(
          exerciseIndex: state.setTimerExerciseIndex,
          setIndex: state.setTimerSetIndex,
        ),
      );
    } else {
      emit(
        state.copyWith(
          exercises: exercises,
          setTimerSecondsRemaining: remaining,
        ),
      );
    }
  }

  void _onSetTimerStopped(
    WorkoutSetTimerStopped event,
    Emitter<WorkoutSessionState> emit,
  ) {
    _setTimer?.cancel();
    emit(state.copyWith(setTimerRunning: false, setTimerSecondsRemaining: 0));
  }
}
