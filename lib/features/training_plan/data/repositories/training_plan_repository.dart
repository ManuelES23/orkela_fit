import 'package:drift/drift.dart';
import 'package:orkela_fit/core/database/app_database.dart';
import 'package:orkela_fit/core/database/enums.dart';

import '../../domain/services/plan_generator_service.dart';

/// Data class holding a plan day with its exercises and exercise details.
class PlanDayWithExercises {
  const PlanDayWithExercises({required this.day, required this.exercises});

  final PlanDay day;
  final List<PlanExerciseWithDetails> exercises;
}

/// A plan exercise joined with its exercise details and muscle group.
class PlanExerciseWithDetails {
  const PlanExerciseWithDetails({
    required this.planExercise,
    required this.exercise,
    required this.muscleGroup,
  });

  final PlanExercise planExercise;
  final Exercise exercise;
  final MuscleGroup muscleGroup;
}

class TrainingPlanRepository {
  const TrainingPlanRepository({
    required AppDatabase db,
    required PlanGeneratorService generator,
  }) : _db = db,
       _generator = generator;

  final AppDatabase _db;
  final PlanGeneratorService _generator;

  Stream<TrainingPlan?> watchActivePlan() =>
      _db.trainingPlanDao.watchActivePlan();

  Future<TrainingPlan?> getActivePlan() => _db.trainingPlanDao.getActivePlan();

  Future<List<PlanDay>> getDaysForPlan(int planId) =>
      _db.trainingPlanDao.getDaysForPlan(planId);

  Stream<List<PlanDay>> watchDaysForPlan(int planId) =>
      _db.trainingPlanDao.watchDaysForPlan(planId);

  Future<List<PlanExerciseWithDetails>> getExercisesForDay(
    int planDayId,
  ) async {
    final planExercises = await _db.trainingPlanDao.getExercisesForDay(
      planDayId,
    );
    final result = <PlanExerciseWithDetails>[];
    for (final pe in planExercises) {
      final exercise =
          await (_db.select(_db.exercises)
            ..where((e) => e.id.equals(pe.exerciseId))).getSingle();
      final muscleGroup =
          await (_db.select(_db.muscleGroups)
            ..where((mg) => mg.id.equals(exercise.muscleGroupId))).getSingle();
      result.add(
        PlanExerciseWithDetails(
          planExercise: pe,
          exercise: exercise,
          muscleGroup: muscleGroup,
        ),
      );
    }
    return result;
  }

  Future<int> generatePlan() async {
    final profile = await _db.userProfileDao.getProfile();
    if (profile == null) {
      throw StateError('No user profile found');
    }
    final level = await _db.userLevelDao.getByUserId(profile.id);
    return _generator.generatePlan(
      profile,
      userLevel: level?.currentLevel ?? 0,
    );
  }

  Future<void> deletePlan(int planId) async {
    // Delete exercises for each day first
    final days = await _db.trainingPlanDao.getDaysForPlan(planId);
    for (final day in days) {
      final exercises = await _db.trainingPlanDao.getExercisesForDay(day.id);
      for (final exercise in exercises) {
        await (_db.delete(_db.planExercises)
          ..where((e) => e.id.equals(exercise.id))).go();
      }
      await _db.trainingPlanDao.deleteDay(day.id);
    }
    await _db.trainingPlanDao.deletePlan(planId);
  }

  /// Returns all exercises with their muscle group, filtered by user location.
  Future<List<({Exercise exercise, MuscleGroup muscleGroup})>>
  getAvailableExercises() async {
    final profile = await _db.userProfileDao.getProfile();
    if (profile == null) return [];

    final locationValues =
        profile.trainingLocation == TrainingLocation.home
            ? [ExerciseLocation.home.index, ExerciseLocation.both.index]
            : [ExerciseLocation.gym.index, ExerciseLocation.both.index];

    final exercises =
        await (_db.select(_db.exercises)
              ..where((e) => e.location.isIn(locationValues))
              ..orderBy([(e) => OrderingTerm.asc(e.muscleGroupId)]))
            .get();

    final muscleGroups = await _db.select(_db.muscleGroups).get();
    final mgMap = {for (final mg in muscleGroups) mg.id: mg};

    return exercises
        .map((e) => (exercise: e, muscleGroup: mgMap[e.muscleGroupId]!))
        .toList();
  }

  /// Adds an exercise to a plan day at the end (marked as manually added).
  Future<void> addExerciseToPlanDay({
    required int planDayId,
    required int exerciseId,
    required int sets,
    required int reps,
    required int restSeconds,
    int durationSeconds = 0,
  }) async {
    final existing = await _db.trainingPlanDao.getExercisesForDay(planDayId);
    final nextOrder = existing.isEmpty ? 0 : existing.last.orderIndex + 1;
    await _db.trainingPlanDao.insertExercise(
      PlanExercisesCompanion(
        planDayId: Value(planDayId),
        exerciseId: Value(exerciseId),
        sets: Value(sets),
        reps: Value(reps),
        restSeconds: Value(restSeconds),
        orderIndex: Value(nextOrder),
        isManuallyAdded: const Value(true),
        durationSeconds: Value(durationSeconds),
      ),
    );
  }

  /// Removes an exercise from a plan day.
  Future<void> removeExerciseFromPlanDay(int planExerciseId) async {
    await (_db.delete(_db.planExercises)
      ..where((e) => e.id.equals(planExerciseId))).go();
  }

  /// Swaps a plan exercise for a similar one (same muscle group, compatible
  /// location, not already in the day).
  Future<void> swapExercise(int planExerciseId) async {
    final planExercise =
        await (_db.select(_db.planExercises)
          ..where((e) => e.id.equals(planExerciseId))).getSingle();

    final currentExercise =
        await (_db.select(_db.exercises)
          ..where((e) => e.id.equals(planExercise.exerciseId))).getSingle();

    // Get all exercises in this day to exclude them
    final dayExercises = await _db.trainingPlanDao.getExercisesForDay(
      planExercise.planDayId,
    );
    final usedExerciseIds = dayExercises.map((e) => e.exerciseId).toSet();

    // Get user location to filter compatible exercises
    final profile = await _db.userProfileDao.getProfile();
    final locationValues =
        profile?.trainingLocation == TrainingLocation.home
            ? [ExerciseLocation.home.index, ExerciseLocation.both.index]
            : [ExerciseLocation.gym.index, ExerciseLocation.both.index];

    // Find similar exercises: same muscle group, compatible location, not used
    final candidates =
        await (_db.select(_db.exercises)..where(
          (e) =>
              e.muscleGroupId.equals(currentExercise.muscleGroupId) &
              e.location.isIn(locationValues) &
              e.id.isNotIn(usedExerciseIds),
        )).get();

    if (candidates.isEmpty) return;

    // Pick a random candidate
    candidates.shuffle();
    final replacement = candidates.first;

    // Update the plan exercise to use the new exercise
    await (_db.update(_db.planExercises)..where(
      (e) => e.id.equals(planExerciseId),
    )).write(PlanExercisesCompanion(exerciseId: Value(replacement.id)));
  }

  /// Returns the set of plan day IDs that have been completed this week.
  Future<Set<int>> getCompletedDayIdsThisWeek(List<PlanDay> days) async {
    if (days.isEmpty) return {};
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
    final end = start.add(const Duration(days: 7));

    final dayIds = days.map((d) => d.id).toList();
    final sessions = await _db.workoutSessionDao
        .getCompletedSessionsForPlanDays(dayIds);

    return sessions
        .where((s) => !s.date.isBefore(start) && s.date.isBefore(end))
        .where((s) => s.planDayId != null)
        .map((s) => s.planDayId!)
        .toSet();
  }

  /// Returns true if all plan days have been completed this week.
  Future<bool> isWeekComplete(List<PlanDay> days) async {
    final completedIds = await getCompletedDayIdsThisWeek(days);
    return days.every((d) => completedIds.contains(d.id));
  }

  /// Generates the next week's plan based on the current one.
  Future<int> generateNextWeekPlan() async {
    final profile = await _db.userProfileDao.getProfile();
    if (profile == null) throw StateError('No user profile found');
    final level = await _db.userLevelDao.getByUserId(profile.id);
    return _generator.generatePlan(
      profile,
      userLevel: level?.currentLevel ?? 0,
    );
  }
}
