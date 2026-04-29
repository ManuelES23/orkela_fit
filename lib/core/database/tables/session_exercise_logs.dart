import 'package:drift/drift.dart';

import 'exercises.dart';
import 'workout_sessions.dart';

class SessionExerciseLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sessionId => integer().references(WorkoutSessions, #id)();
  IntColumn get exerciseId => integer().references(Exercises, #id)();
  IntColumn get setNumber => integer()();
  IntColumn get reps => integer()();
  RealColumn get weight => real().withDefault(const Constant(0))();
  BoolColumn get completed => boolean().withDefault(const Constant(true))();
  IntColumn get durationSeconds => integer().withDefault(const Constant(0))();
}
