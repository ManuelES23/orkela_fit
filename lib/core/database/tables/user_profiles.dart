import 'package:drift/drift.dart';

import '../enums.dart';

class UserProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  IntColumn get age => integer().nullable()();
  RealColumn get weight => real().nullable()();
  RealColumn get height => real().nullable()();
  IntColumn get gender => intEnum<Gender>()();
  IntColumn get goal => intEnum<FitnessGoal>()();
  IntColumn get trainingLocation => intEnum<TrainingLocation>()();
  IntColumn get experienceLevel => intEnum<ExperienceLevel>()();
  IntColumn get daysPerWeek => integer().withDefault(const Constant(3))();
  IntColumn get exercisesPerDay => integer().withDefault(const Constant(0))();
  TextColumn get profilePhotoPath => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
