import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orkela_fit/core/database/app_database.dart';
import 'package:orkela_fit/core/database/enums.dart';

import '../../data/repositories/onboarding_repository.dart';

part 'onboarding_event.dart';
part 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc({required OnboardingRepository repository})
    : _repository = repository,
      super(const OnboardingState()) {
    on<OnboardingStarted>(_onStarted);
    on<OnboardingPageChanged>(_onPageChanged);
    on<OnboardingNameChanged>(_onNameChanged);
    on<OnboardingAgeChanged>(_onAgeChanged);
    on<OnboardingWeightChanged>(_onWeightChanged);
    on<OnboardingHeightChanged>(_onHeightChanged);
    on<OnboardingGenderSelected>(_onGenderSelected);
    on<OnboardingGoalSelected>(_onGoalSelected);
    on<OnboardingLocationSelected>(_onLocationSelected);
    on<OnboardingMuscleGroupToggled>(_onMuscleGroupToggled);
    on<OnboardingFullBodyToggled>(_onFullBodyToggled);
    on<OnboardingLevelSelected>(_onLevelSelected);
    on<OnboardingDaysPerWeekChanged>(_onDaysPerWeekChanged);
    on<OnboardingExercisesPerDayChanged>(_onExercisesPerDayChanged);
    on<OnboardingSubmitted>(_onSubmitted);
  }

  final OnboardingRepository _repository;

  Future<void> _onStarted(
    OnboardingStarted event,
    Emitter<OnboardingState> emit,
  ) async {
    final muscleGroups = await _repository.getMuscleGroups();
    final allIds = muscleGroups.map((mg) => mg.id).toList();
    emit(
      state.copyWith(
        availableMuscleGroups: muscleGroups,
        selectedMuscleGroupIds: allIds,
        isFullBody: true,
      ),
    );
  }

  void _onPageChanged(
    OnboardingPageChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(currentPage: event.page));
  }

  void _onNameChanged(
    OnboardingNameChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(name: event.name));
  }

  void _onAgeChanged(
    OnboardingAgeChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(age: event.age));
  }

  void _onWeightChanged(
    OnboardingWeightChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(weight: event.weight));
  }

  void _onHeightChanged(
    OnboardingHeightChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(height: event.height));
  }

  void _onGenderSelected(
    OnboardingGenderSelected event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(gender: event.gender));
  }

  void _onGoalSelected(
    OnboardingGoalSelected event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(goal: event.goal));
  }

  void _onLocationSelected(
    OnboardingLocationSelected event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(location: event.location));
  }

  void _onMuscleGroupToggled(
    OnboardingMuscleGroupToggled event,
    Emitter<OnboardingState> emit,
  ) {
    final current = List<int>.from(state.selectedMuscleGroupIds);
    if (current.contains(event.muscleGroupId)) {
      current.remove(event.muscleGroupId);
    } else {
      current.add(event.muscleGroupId);
    }
    final allIds = state.availableMuscleGroups.map((mg) => mg.id).toList();
    emit(
      state.copyWith(
        selectedMuscleGroupIds: current,
        isFullBody: current.length == allIds.length,
      ),
    );
  }

  void _onFullBodyToggled(
    OnboardingFullBodyToggled event,
    Emitter<OnboardingState> emit,
  ) {
    if (event.isFullBody) {
      final allIds = state.availableMuscleGroups.map((mg) => mg.id).toList();
      emit(state.copyWith(isFullBody: true, selectedMuscleGroupIds: allIds));
    } else {
      emit(state.copyWith(isFullBody: false, selectedMuscleGroupIds: const []));
    }
  }

  void _onLevelSelected(
    OnboardingLevelSelected event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(level: event.level));
  }

  void _onDaysPerWeekChanged(
    OnboardingDaysPerWeekChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(daysPerWeek: event.days));
  }

  void _onExercisesPerDayChanged(
    OnboardingExercisesPerDayChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(exercisesPerDay: event.count));
  }

  Future<void> _onSubmitted(
    OnboardingSubmitted event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(state.copyWith(status: OnboardingStatus.submitting));
    try {
      await _repository.saveProfile(
        name: state.name,
        age: state.age,
        weight: state.weight,
        height: state.height,
        gender: state.gender,
        goal: state.goal,
        location: state.location,
        level: state.level,
        daysPerWeek: state.daysPerWeek,
        exercisesPerDay: state.exercisesPerDay,
        selectedMuscleGroupIds: state.selectedMuscleGroupIds,
      );
      emit(state.copyWith(status: OnboardingStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: OnboardingStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
