import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orkela_fit/core/database/app_database.dart';

import '../../data/repositories/training_plan_repository.dart';

part 'training_plan_event.dart';
part 'training_plan_state.dart';

class TrainingPlanBloc extends Bloc<TrainingPlanEvent, TrainingPlanState> {
  TrainingPlanBloc({required TrainingPlanRepository repository})
    : _repository = repository,
      super(const TrainingPlanState()) {
    on<TrainingPlanStarted>(_onStarted);
    on<TrainingPlanGenerated>(_onGenerated);
    on<TrainingPlanDaySelected>(_onDaySelected);
    on<TrainingPlanExerciseAdded>(_onExerciseAdded);
    on<TrainingPlanExerciseRemoved>(_onExerciseRemoved);
    on<TrainingPlanExerciseSwapped>(_onExerciseSwapped);
    on<TrainingPlanRefreshed>(_onRefreshed);
    on<TrainingPlanWeekCompleted>(_onWeekCompleted);
  }

  final TrainingPlanRepository _repository;

  Future<void> _onStarted(
    TrainingPlanStarted event,
    Emitter<TrainingPlanState> emit,
  ) async {
    emit(state.copyWith(status: TrainingPlanStatus.loading));
    await emit.forEach<TrainingPlan?>(
      _repository.watchActivePlan(),
      onData: (plan) {
        if (plan == null) {
          return state.copyWith(status: TrainingPlanStatus.empty);
        }
        add(TrainingPlanDaySelected(planId: plan.id, dayIndex: 0));
        return state.copyWith(
          status: TrainingPlanStatus.loaded,
          activePlan: plan,
        );
      },
      onError:
          (error, _) => state.copyWith(
            status: TrainingPlanStatus.error,
            errorMessage: error.toString(),
          ),
    );
  }

  Future<void> _onGenerated(
    TrainingPlanGenerated event,
    Emitter<TrainingPlanState> emit,
  ) async {
    emit(state.copyWith(status: TrainingPlanStatus.generating));
    try {
      await _repository.generatePlan();
      // The stream from _onStarted will automatically pick up the new plan
    } catch (e) {
      emit(
        state.copyWith(
          status: TrainingPlanStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onDaySelected(
    TrainingPlanDaySelected event,
    Emitter<TrainingPlanState> emit,
  ) async {
    try {
      final days = await _repository.getDaysForPlan(event.planId);
      if (days.isEmpty) return;

      final safeIndex = event.dayIndex.clamp(0, days.length - 1);
      final selectedDay = days[safeIndex];
      final exercises = await _repository.getExercisesForDay(selectedDay.id);
      final completedIds = await _repository.getCompletedDayIdsThisWeek(days);

      emit(
        state.copyWith(
          days: days,
          selectedDayIndex: safeIndex,
          dayExercises: exercises,
          completedDayIds: completedIds,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: TrainingPlanStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onExerciseAdded(
    TrainingPlanExerciseAdded event,
    Emitter<TrainingPlanState> emit,
  ) async {
    try {
      await _repository.addExerciseToPlanDay(
        planDayId: event.planDayId,
        exerciseId: event.exerciseId,
        sets: event.sets,
        reps: event.reps,
        restSeconds: event.restSeconds,
        durationSeconds: event.durationSeconds,
      );
      // Refresh current day exercises
      final exercises = await _repository.getExercisesForDay(event.planDayId);
      emit(state.copyWith(dayExercises: exercises));
    } catch (e) {
      emit(
        state.copyWith(
          status: TrainingPlanStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onExerciseRemoved(
    TrainingPlanExerciseRemoved event,
    Emitter<TrainingPlanState> emit,
  ) async {
    try {
      await _repository.removeExerciseFromPlanDay(event.planExerciseId);
      // Refresh current day exercises
      if (state.selectedDay != null) {
        final exercises = await _repository.getExercisesForDay(
          state.selectedDay!.id,
        );
        emit(state.copyWith(dayExercises: exercises));
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: TrainingPlanStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onExerciseSwapped(
    TrainingPlanExerciseSwapped event,
    Emitter<TrainingPlanState> emit,
  ) async {
    try {
      await _repository.swapExercise(event.planExerciseId);
      // Refresh current day exercises
      if (state.selectedDay != null) {
        final exercises = await _repository.getExercisesForDay(
          state.selectedDay!.id,
        );
        emit(state.copyWith(dayExercises: exercises));
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: TrainingPlanStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    TrainingPlanRefreshed event,
    Emitter<TrainingPlanState> emit,
  ) async {
    if (state.activePlan == null) return;
    try {
      final days = await _repository.getDaysForPlan(state.activePlan!.id);
      final completedIds = await _repository.getCompletedDayIdsThisWeek(days);
      final safeIndex = state.selectedDayIndex.clamp(0, days.length - 1);
      final selectedDay = days.isNotEmpty ? days[safeIndex] : null;
      final exercises =
          selectedDay != null
              ? await _repository.getExercisesForDay(selectedDay.id)
              : <PlanExerciseWithDetails>[];

      emit(
        state.copyWith(
          days: days,
          selectedDayIndex: safeIndex,
          dayExercises: exercises,
          completedDayIds: completedIds,
        ),
      );

      // Auto-generate next week if all days completed
      if (days.isNotEmpty && days.every((d) => completedIds.contains(d.id))) {
        add(const TrainingPlanWeekCompleted());
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: TrainingPlanStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onWeekCompleted(
    TrainingPlanWeekCompleted event,
    Emitter<TrainingPlanState> emit,
  ) async {
    try {
      await _repository.generateNextWeekPlan();
      // The stream from _onStarted will pick up the new plan
    } catch (e) {
      emit(
        state.copyWith(
          status: TrainingPlanStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
