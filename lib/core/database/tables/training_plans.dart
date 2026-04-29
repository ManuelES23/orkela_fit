import 'package:drift/drift.dart';

import '../enums.dart';

class TrainingPlans extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get userId => integer()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  IntColumn get goal => intEnum<FitnessGoal>()();
  IntColumn get daysPerWeek => integer()();
  IntColumn get location => intEnum<TrainingLocation>()();
  TextColumn get targetMuscleGroups =>
      text().withDefault(const Constant('[]'))();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
