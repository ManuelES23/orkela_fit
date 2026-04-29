import 'package:drift/drift.dart';
import 'package:orkela_fit/core/database/app_database.dart';

/// A single exercise performed in a session with all its logged sets.
class ExerciseDetail {
  const ExerciseDetail({required this.exercise, required this.logs});

  final Exercise exercise;
  final List<SessionExerciseLog> logs;
}

/// A completed workout session with its exercise details.
class SessionSummary {
  const SessionSummary({
    required this.session,
    required this.totalSets,
    this.exerciseDetails = const [],
  });

  final WorkoutSession session;
  final int totalSets;
  final List<ExerciseDetail> exerciseDetails;
}

class HistoryRepository {
  const HistoryRepository({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  Stream<List<WorkoutSession>> watchAllSessions() =>
      _db.workoutSessionDao.watchAllSessions();

  Future<List<WorkoutSession>> getSessionsByDateRange(
    DateTime start,
    DateTime end,
  ) => _db.workoutSessionDao.getSessionsByDateRange(start, end);

  Future<List<WorkoutSession>> getSessionsForDay(DateTime day) {
    final start = DateTime(day.year, day.month, day.day);
    final end = start.add(const Duration(days: 1));
    return _db.workoutSessionDao.getSessionsByDateRange(start, end);
  }

  Future<List<SessionExerciseLog>> getLogsForSession(int sessionId) =>
      _db.workoutSessionDao.getLogsForSession(sessionId);

  Future<SessionSummary> getSessionSummary(WorkoutSession session) async {
    final logs = await _db.workoutSessionDao.getLogsForSession(session.id);

    // Group logs by exercise
    final groupedLogs = <int, List<SessionExerciseLog>>{};
    for (final log in logs) {
      groupedLogs.putIfAbsent(log.exerciseId, () => []).add(log);
    }

    final details = <ExerciseDetail>[];
    for (final entry in groupedLogs.entries) {
      final exercise = await _db.exerciseDao.getById(entry.key);
      details.add(ExerciseDetail(exercise: exercise, logs: entry.value));
    }

    return SessionSummary(
      session: session,
      totalSets: logs.length,
      exerciseDetails: details,
    );
  }

  Future<List<SessionSummary>> getSessionSummariesForDay(DateTime day) async {
    final sessions = await getSessionsForDay(day);
    final summaries = <SessionSummary>[];
    for (final session in sessions) {
      summaries.add(await getSessionSummary(session));
    }
    return summaries;
  }

  /// Returns all dates that have at least one completed session in the given month.
  Future<Set<DateTime>> getTrainedDatesInMonth(int year, int month) async {
    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);
    final sessions = await _db.workoutSessionDao.getSessionsByDateRange(
      start,
      end,
    );
    return sessions
        .where((s) => s.completed)
        .map((s) => DateTime(s.date.year, s.date.month, s.date.day))
        .toSet();
  }

  // -- Rest days --

  Future<Set<DateTime>> getRestDatesInMonth(int year, int month) async {
    final profile = await _db.userProfileDao.getProfile();
    if (profile == null) return {};
    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);
    final restDays = await _db.restDayDao.getByDateRange(
      profile.id,
      start,
      end,
    );
    return restDays
        .map((r) => DateTime(r.date.year, r.date.month, r.date.day))
        .toSet();
  }

  Future<void> toggleRestDay(DateTime date) async {
    final profile = await _db.userProfileDao.getProfile();
    if (profile == null) return;
    final normalized = DateTime(date.year, date.month, date.day);
    final existing = await _db.restDayDao.getByDate(profile.id, normalized);
    if (existing != null) {
      await _db.restDayDao.deleteRestDay(existing.id);
    } else {
      await _db.restDayDao.insertRestDay(
        RestDaysCompanion(userId: Value(profile.id), date: Value(normalized)),
      );
    }
  }

  Future<bool> isRestDay(DateTime date) async {
    final profile = await _db.userProfileDao.getProfile();
    if (profile == null) return false;
    final existing = await _db.restDayDao.getByDate(profile.id, date);
    return existing != null;
  }
}
