// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_session_dao.dart';

// ignore_for_file: type=lint
mixin _$WorkoutSessionDaoMixin on DatabaseAccessor<AppDatabase> {
  $TrainingPlansTable get trainingPlans => attachedDatabase.trainingPlans;
  $PlanDaysTable get planDays => attachedDatabase.planDays;
  $WorkoutSessionsTable get workoutSessions => attachedDatabase.workoutSessions;
  $MuscleGroupsTable get muscleGroups => attachedDatabase.muscleGroups;
  $ExercisesTable get exercises => attachedDatabase.exercises;
  $SessionExerciseLogsTable get sessionExerciseLogs =>
      attachedDatabase.sessionExerciseLogs;
  WorkoutSessionDaoManager get managers => WorkoutSessionDaoManager(this);
}

class WorkoutSessionDaoManager {
  final _$WorkoutSessionDaoMixin _db;
  WorkoutSessionDaoManager(this._db);
  $$TrainingPlansTableTableManager get trainingPlans =>
      $$TrainingPlansTableTableManager(_db.attachedDatabase, _db.trainingPlans);
  $$PlanDaysTableTableManager get planDays =>
      $$PlanDaysTableTableManager(_db.attachedDatabase, _db.planDays);
  $$WorkoutSessionsTableTableManager get workoutSessions =>
      $$WorkoutSessionsTableTableManager(
        _db.attachedDatabase,
        _db.workoutSessions,
      );
  $$MuscleGroupsTableTableManager get muscleGroups =>
      $$MuscleGroupsTableTableManager(_db.attachedDatabase, _db.muscleGroups);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db.attachedDatabase, _db.exercises);
  $$SessionExerciseLogsTableTableManager get sessionExerciseLogs =>
      $$SessionExerciseLogsTableTableManager(
        _db.attachedDatabase,
        _db.sessionExerciseLogs,
      );
}
