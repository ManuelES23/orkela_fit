import 'package:drift/drift.dart';

import '../enums.dart';
import 'muscle_groups.dart';

class Exercises extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameKey => text().withLength(min: 1, max: 100)();
  TextColumn get descriptionKey => text().withLength(min: 1, max: 100)();
  IntColumn get muscleGroupId => integer().references(MuscleGroups, #id)();
  IntColumn get location => intEnum<ExerciseLocation>()();
  TextColumn get equipmentNeeded => text().withDefault(const Constant(''))();
  IntColumn get difficulty => integer()();
  BoolColumn get isTimeBased => boolean().withDefault(const Constant(false))();
}
