import 'package:drift/drift.dart';

class UserMuscleGroupSelections extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get userId => integer()();
  IntColumn get muscleGroupId => integer()();
}
