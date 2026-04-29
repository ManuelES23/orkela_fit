import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:orkela_fit/core/database/app_database.dart';
import 'package:orkela_fit/core/database/enums.dart';

/// Generates a personalized training plan based on user profile data.
class PlanGeneratorService {
  const PlanGeneratorService({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  /// Generates a full training plan and persists it to the database.
  /// Returns the ID of the created [TrainingPlan].
  /// [userLevel] applies bonus sets/reps/difficulty scaling when > 0.
  Future<int> generatePlan(UserProfile profile, {int userLevel = 0}) async {
    // 2. Get selected muscle groups for this user
    final selections =
        await (_db.select(_db.userMuscleGroupSelections)
          ..where((s) => s.userId.equals(profile.id))).get();
    final selectedGroupIds = selections.map((s) => s.muscleGroupId).toList();

    // If no selection, use all groups
    final allGroups = await _db.muscleGroupDao.getAll();
    final targetGroupIds =
        selectedGroupIds.isEmpty
            ? allGroups.map((g) => g.id).toList()
            : selectedGroupIds;

    // 3. Build the exercise location filter based on training location
    final exerciseLocation =
        profile.trainingLocation == TrainingLocation.home
            ? ExerciseLocation.home
            : ExerciseLocation.gym;

    // 4. Collect exercises per muscle group
    final exercisesByGroup = <int, List<Exercise>>{};
    for (final groupId in targetGroupIds) {
      final exercises = await _db.exerciseDao.getByMuscleGroupAndLocation(
        groupId,
        exerciseLocation,
      );
      if (exercises.isNotEmpty) {
        exercisesByGroup[groupId] = exercises;
      }
    }

    // 5. Distribute muscle groups across training days.
    // Only use groups that have available exercises.
    final availableGroupIds =
        targetGroupIds.where((id) => exercisesByGroup.containsKey(id)).toList();

    // Fall back to targetGroupIds if somehow all are empty
    final groupsForPlan =
        availableGroupIds.isNotEmpty ? availableGroupIds : targetGroupIds;

    final dayAssignments = _distributeMuscleGroups(
      muscleGroupIds: groupsForPlan,
      daysPerWeek: profile.daysPerWeek,
      goal: profile.goal,
    );

    // 6. Get sets/reps/rest config based on goal and level
    final config = _getTrainingConfig(
      profile.goal,
      profile.experienceLevel,
      profile.exercisesPerDay,
      userLevel: userLevel,
    );

    // Wrap all writes in a transaction so the stream only fires once
    // everything (plan + all days + all exercises) is committed.
    return _db.transaction(() async {
      // 1. Deactivate existing plans
      await _db.trainingPlanDao.deactivateAllPlans();

      // 7. Create the training plan
      final planId = await _db.trainingPlanDao.insertPlan(
        TrainingPlansCompanion(
          userId: Value(profile.id),
          name: Value(_planName(profile.goal)),
          goal: Value(profile.goal),
          daysPerWeek: Value(profile.daysPerWeek),
          location: Value(profile.trainingLocation),
          targetMuscleGroups: Value(jsonEncode(targetGroupIds)),
          startDate: Value(DateTime.now()),
          isActive: const Value(true),
        ),
      );

      // 8. Create plan days and exercises
      final rng = Random();
      for (var i = 0; i < dayAssignments.length; i++) {
        final groupIds = dayAssignments[i];

        final dayId = await _db.trainingPlanDao.insertDay(
          PlanDaysCompanion(
            planId: Value(planId),
            dayOfWeek: Value(i + 1),
            name: Value(_dayName(groupIds, allGroups)),
            orderIndex: Value(i),
          ),
        );

        var exerciseOrder = 0;
        final dayExercises = <({int exerciseId, int groupId})>[];

        for (final groupId in groupIds) {
          final available = exercisesByGroup[groupId];
          if (available == null || available.isEmpty) continue;

          // Pick exercises based on difficulty matching the user level
          final filtered = _filterByDifficulty(
            available,
            profile.experienceLevel,
            userLevel: userLevel,
          );
          final selected = _pickExercises(
            filtered.isNotEmpty ? filtered : available,
            config.exercisesPerGroup,
            rng,
          );

          for (final exercise in selected) {
            dayExercises.add((exerciseId: exercise.id, groupId: groupId));
          }
        }

        // Cap total exercises per day if user set a custom limit
        final exercisesToInsert =
            config.totalExercisesPerDay > 0 &&
                    dayExercises.length > config.totalExercisesPerDay
                ? dayExercises.sublist(0, config.totalExercisesPerDay)
                : dayExercises;

        for (final entry in exercisesToInsert) {
          final ex = exercisesByGroup[entry.groupId]?.firstWhere(
            (e) => e.id == entry.exerciseId,
          );
          final isTimeBased = ex?.isTimeBased ?? false;
          final duration =
              isTimeBased
                  ? _getTimeDuration(
                    profile.experienceLevel,
                    userLevel: userLevel,
                  )
                  : 0;

          await _db.trainingPlanDao.insertExercise(
            PlanExercisesCompanion(
              planDayId: Value(dayId),
              exerciseId: Value(entry.exerciseId),
              sets: Value(config.sets),
              reps: Value(isTimeBased ? 1 : config.reps),
              restSeconds: Value(config.restSeconds),
              orderIndex: Value(exerciseOrder),
              durationSeconds: Value(duration),
            ),
          );
          exerciseOrder++;
        }
      }

      return planId;
    });
  }

  /// Distributes muscle groups across training days.
  List<List<int>> _distributeMuscleGroups({
    required List<int> muscleGroupIds,
    required int daysPerWeek,
    required FitnessGoal goal,
  }) {
    final days = <List<int>>[];
    final totalGroups = muscleGroupIds.length;

    if (daysPerWeek >= totalGroups) {
      // One or more groups per day, some days repeat
      for (var i = 0; i < daysPerWeek; i++) {
        days.add([muscleGroupIds[i % totalGroups]]);
      }
    } else {
      // Multiple groups per day — round-robin distribution to ensure
      // exactly daysPerWeek days are produced.
      for (var i = 0; i < daysPerWeek; i++) {
        days.add(<int>[]);
      }
      for (var i = 0; i < totalGroups; i++) {
        days[i % daysPerWeek].add(muscleGroupIds[i]);
      }
    }
    return days;
  }

  /// Returns training parameters based on goal, level, and custom exercises per day.
  _TrainingConfig _getTrainingConfig(
    FitnessGoal goal,
    ExperienceLevel level,
    int customExercisesPerDay, {
    int userLevel = 0,
  }) {
    final baseSets = switch (level) {
      ExperienceLevel.beginner => 3,
      ExperienceLevel.intermediate => 4,
      ExperienceLevel.advanced => 4,
    };

    final defaultExercisesPerGroup = switch (goal) {
      FitnessGoal.loseWeight => level == ExperienceLevel.beginner ? 2 : 3,
      FitnessGoal.gainMuscle => level == ExperienceLevel.beginner ? 2 : 3,
      FitnessGoal.maintain => 2,
    };

    // Level scaling: bonus sets and reps as user levels up
    final bonusSets = (userLevel ~/ 5).clamp(0, 3);
    final bonusReps = (userLevel ~/ 3).clamp(0, 5);

    return switch (goal) {
      FitnessGoal.loseWeight => _TrainingConfig(
        sets: baseSets + bonusSets,
        reps: 15 + bonusReps,
        restSeconds: 30,
        exercisesPerGroup: defaultExercisesPerGroup,
        totalExercisesPerDay: customExercisesPerDay,
      ),
      FitnessGoal.gainMuscle => _TrainingConfig(
        sets: baseSets + bonusSets,
        reps: (level == ExperienceLevel.advanced ? 8 : 10) + bonusReps,
        restSeconds: 90,
        exercisesPerGroup: defaultExercisesPerGroup,
        totalExercisesPerDay: customExercisesPerDay,
      ),
      FitnessGoal.maintain => _TrainingConfig(
        sets: baseSets + bonusSets,
        reps: 12 + bonusReps,
        restSeconds: 60,
        exercisesPerGroup: defaultExercisesPerGroup,
        totalExercisesPerDay: customExercisesPerDay,
      ),
    };
  }

  List<Exercise> _filterByDifficulty(
    List<Exercise> exercises,
    ExperienceLevel level, {
    int userLevel = 0,
  }) {
    final int maxDiff;
    if (userLevel >= 10) {
      maxDiff = 3;
    } else if (userLevel >= 5) {
      maxDiff = 2;
    } else {
      maxDiff = switch (level) {
        ExperienceLevel.beginner => 1,
        ExperienceLevel.intermediate => 2,
        ExperienceLevel.advanced => 3,
      };
    }
    return exercises.where((e) => e.difficulty <= maxDiff).toList();
  }

  List<Exercise> _pickExercises(List<Exercise> pool, int count, Random rng) {
    final shuffled = List<Exercise>.from(pool)..shuffle(rng);
    return shuffled.take(count).toList();
  }

  /// Returns target duration in seconds for time-based exercises.
  int _getTimeDuration(ExperienceLevel level, {int userLevel = 0}) {
    final base = switch (level) {
      ExperienceLevel.beginner => 20,
      ExperienceLevel.intermediate => 30,
      ExperienceLevel.advanced => 45,
    };
    final bonus = (userLevel * 2).clamp(0, 30);
    return base + bonus;
  }

  String _planName(FitnessGoal goal) {
    return switch (goal) {
      FitnessGoal.loseWeight => 'Fat Burn Program',
      FitnessGoal.gainMuscle => 'Hypertrophy Program',
      FitnessGoal.maintain => 'Maintenance Program',
    };
  }

  String _dayName(List<int> groupIds, List<MuscleGroup> allGroups) {
    final names =
        groupIds
            .map((id) => allGroups.firstWhere((g) => g.id == id).nameKey)
            .toList();
    return names.join(' + ');
  }
}

class _TrainingConfig {
  const _TrainingConfig({
    required this.sets,
    required this.reps,
    required this.restSeconds,
    required this.exercisesPerGroup,
    this.totalExercisesPerDay = 0,
  });

  final int sets;
  final int reps;
  final int restSeconds;
  final int exercisesPerGroup;

  /// When > 0, caps the total exercises per training day to this value.
  final int totalExercisesPerDay;
}
