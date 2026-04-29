import 'package:drift/drift.dart';

class MuscleGroups extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameKey => text().withLength(min: 1, max: 50)();
  TextColumn get iconName => text().withLength(min: 1, max: 50)();
}
