import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/plan_days.dart';
import '../tables/plan_exercises.dart';
import '../tables/training_plans.dart';

part 'training_plan_dao.g.dart';

@DriftAccessor(tables: [TrainingPlans, PlanDays, PlanExercises])
class TrainingPlanDao extends DatabaseAccessor<AppDatabase>
    with _$TrainingPlanDaoMixin {
  TrainingPlanDao(super.db);

  // -- Training Plans --

  Future<List<TrainingPlan>> getAllPlans() => select(trainingPlans).get();

  Future<TrainingPlan?> getActivePlan() =>
      (select(trainingPlans)
        ..where((p) => p.isActive.equals(true))).getSingleOrNull();

  Stream<TrainingPlan?> watchActivePlan() =>
      (select(trainingPlans)
        ..where((p) => p.isActive.equals(true))).watchSingleOrNull();

  Future<int> insertPlan(TrainingPlansCompanion entry) =>
      into(trainingPlans).insert(entry);

  Future<bool> updatePlan(TrainingPlan entry) =>
      update(trainingPlans).replace(entry);

  Future<void> deactivateAllPlans() => (update(trainingPlans)..where(
    (p) => p.isActive.equals(true),
  )).write(const TrainingPlansCompanion(isActive: Value(false)));

  Future<int> deletePlan(int id) =>
      (delete(trainingPlans)..where((t) => t.id.equals(id))).go();

  // -- Plan Days --

  Future<List<PlanDay>> getDaysForPlan(int planId) =>
      (select(planDays)
            ..where((d) => d.planId.equals(planId))
            ..orderBy([(d) => OrderingTerm.asc(d.orderIndex)]))
          .get();

  Stream<List<PlanDay>> watchDaysForPlan(int planId) =>
      (select(planDays)
            ..where((d) => d.planId.equals(planId))
            ..orderBy([(d) => OrderingTerm.asc(d.orderIndex)]))
          .watch();

  Future<int> insertDay(PlanDaysCompanion entry) =>
      into(planDays).insert(entry);

  Future<int> deleteDay(int id) =>
      (delete(planDays)..where((t) => t.id.equals(id))).go();

  // -- Plan Exercises --

  Future<List<PlanExercise>> getExercisesForDay(int planDayId) =>
      (select(planExercises)
            ..where((e) => e.planDayId.equals(planDayId))
            ..orderBy([(e) => OrderingTerm.asc(e.orderIndex)]))
          .get();

  Stream<List<PlanExercise>> watchExercisesForDay(int planDayId) =>
      (select(planExercises)
            ..where((e) => e.planDayId.equals(planDayId))
            ..orderBy([(e) => OrderingTerm.asc(e.orderIndex)]))
          .watch();

  Future<int> insertExercise(PlanExercisesCompanion entry) =>
      into(planExercises).insert(entry);

  Future<bool> updateExercise(PlanExercise entry) =>
      update(planExercises).replace(entry);

  Future<int> deleteExercise(int id) =>
      (delete(planExercises)..where((t) => t.id.equals(id))).go();
}
