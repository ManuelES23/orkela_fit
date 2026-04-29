import 'package:drift/drift.dart';

import 'training_plans.dart';

class PlanDays extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get planId => integer().references(TrainingPlans, #id)();
  IntColumn get dayOfWeek => integer()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  IntColumn get orderIndex => integer()();
}
