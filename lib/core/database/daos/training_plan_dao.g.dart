// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_plan_dao.dart';

// ignore_for_file: type=lint
mixin _$TrainingPlanDaoMixin on DatabaseAccessor<AppDatabase> {
  $TrainingPlansTable get trainingPlans => attachedDatabase.trainingPlans;
  $PlanDaysTable get planDays => attachedDatabase.planDays;
  $MuscleGroupsTable get muscleGroups => attachedDatabase.muscleGroups;
  $ExercisesTable get exercises => attachedDatabase.exercises;
  $PlanExercisesTable get planExercises => attachedDatabase.planExercises;
  TrainingPlanDaoManager get managers => TrainingPlanDaoManager(this);
}

class TrainingPlanDaoManager {
  final _$TrainingPlanDaoMixin _db;
  TrainingPlanDaoManager(this._db);
  $$TrainingPlansTableTableManager get trainingPlans =>
      $$TrainingPlansTableTableManager(_db.attachedDatabase, _db.trainingPlans);
  $$PlanDaysTableTableManager get planDays =>
      $$PlanDaysTableTableManager(_db.attachedDatabase, _db.planDays);
  $$MuscleGroupsTableTableManager get muscleGroups =>
      $$MuscleGroupsTableTableManager(_db.attachedDatabase, _db.muscleGroups);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db.attachedDatabase, _db.exercises);
  $$PlanExercisesTableTableManager get planExercises =>
      $$PlanExercisesTableTableManager(_db.attachedDatabase, _db.planExercises);
}
