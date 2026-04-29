import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/session_exercise_logs.dart';
import '../tables/workout_sessions.dart';

part 'workout_session_dao.g.dart';

@DriftAccessor(tables: [WorkoutSessions, SessionExerciseLogs])
class WorkoutSessionDao extends DatabaseAccessor<AppDatabase>
    with _$WorkoutSessionDaoMixin {
  WorkoutSessionDao(super.db);

  // -- Sessions --

  Future<List<WorkoutSession>> getAllSessions() =>
      (select(workoutSessions)
        ..orderBy([(s) => OrderingTerm.desc(s.date)])).get();

  Stream<List<WorkoutSession>> watchAllSessions() =>
      (select(workoutSessions)
        ..orderBy([(s) => OrderingTerm.desc(s.date)])).watch();

  Future<List<WorkoutSession>> getSessionsByDateRange(
    DateTime start,
    DateTime end,
  ) =>
      (select(workoutSessions)
            ..where(
              (s) =>
                  s.date.isBiggerOrEqualValue(start) &
                  s.date.isSmallerOrEqualValue(end),
            )
            ..orderBy([(s) => OrderingTerm.desc(s.date)]))
          .get();

  Future<WorkoutSession> getById(int id) =>
      (select(workoutSessions)..where((s) => s.id.equals(id))).getSingle();

  Future<int> insertSession(WorkoutSessionsCompanion entry) =>
      into(workoutSessions).insert(entry);

  Future<bool> updateSession(WorkoutSession entry) =>
      update(workoutSessions).replace(entry);

  Future<int> deleteSession(int id) =>
      (delete(workoutSessions)..where((t) => t.id.equals(id))).go();

  /// Returns completed sessions for a specific plan day.
  Future<List<WorkoutSession>> getCompletedSessionsForPlanDay(int planDayId) =>
      (select(workoutSessions)
            ..where(
              (s) => s.planDayId.equals(planDayId) & s.completed.equals(true),
            )
            ..orderBy([(s) => OrderingTerm.desc(s.date)]))
          .get();

  /// Returns all completed sessions for the active plan (by plan day IDs).
  Future<List<WorkoutSession>> getCompletedSessionsForPlanDays(
    List<int> planDayIds,
  ) async {
    if (planDayIds.isEmpty) return [];
    return (select(workoutSessions)
          ..where(
            (s) => s.planDayId.isIn(planDayIds) & s.completed.equals(true),
          )
          ..orderBy([(s) => OrderingTerm.desc(s.date)]))
        .get();
  }

  // -- Session Exercise Logs --

  Future<List<SessionExerciseLog>> getLogsForSession(int sessionId) =>
      (select(sessionExerciseLogs)
            ..where((l) => l.sessionId.equals(sessionId))
            ..orderBy([
              (l) => OrderingTerm.asc(l.exerciseId),
              (l) => OrderingTerm.asc(l.setNumber),
            ]))
          .get();

  Stream<List<SessionExerciseLog>> watchLogsForSession(int sessionId) =>
      (select(sessionExerciseLogs)
        ..where((l) => l.sessionId.equals(sessionId))).watch();

  Future<int> insertLog(SessionExerciseLogsCompanion entry) =>
      into(sessionExerciseLogs).insert(entry);

  Future<bool> updateLog(SessionExerciseLog entry) =>
      update(sessionExerciseLogs).replace(entry);

  Future<int> deleteLog(int id) =>
      (delete(sessionExerciseLogs)..where((t) => t.id.equals(id))).go();

  Future<int> deleteLogsForSession(int sessionId) =>
      (delete(sessionExerciseLogs)
        ..where((l) => l.sessionId.equals(sessionId))).go();
}
