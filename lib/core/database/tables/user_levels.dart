import 'package:drift/drift.dart';

import 'user_profiles.dart';

class UserLevels extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get userId => integer().references(UserProfiles, #id)();
  IntColumn get currentLevel => integer().withDefault(const Constant(1))();
  IntColumn get currentXp => integer().withDefault(const Constant(0))();
  IntColumn get totalXp => integer().withDefault(const Constant(0))();
  IntColumn get workoutsCompleted => integer().withDefault(const Constant(0))();
  IntColumn get plansCompleted => integer().withDefault(const Constant(0))();
  IntColumn get streakBestDays => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastWorkoutDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
