import 'package:drift/drift.dart';

import 'exercises.dart';
import 'plan_days.dart';

class PlanExercises extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get planDayId => integer().references(PlanDays, #id)();
  IntColumn get exerciseId => integer().references(Exercises, #id)();
  IntColumn get sets => integer().withDefault(const Constant(3))();
  IntColumn get reps => integer().withDefault(const Constant(12))();
  IntColumn get restSeconds => integer().withDefault(const Constant(60))();
  RealColumn get weight => real().nullable()();
  IntColumn get orderIndex => integer()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isManuallyAdded =>
      boolean().withDefault(const Constant(false))();

  /// Duration in seconds for time-based exercises (e.g. plank 30s).
  IntColumn get durationSeconds => integer().withDefault(const Constant(0))();
}
