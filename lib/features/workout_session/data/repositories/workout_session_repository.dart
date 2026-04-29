import 'package:drift/drift.dart';
import 'package:orkela_fit/core/database/app_database.dart';

/// Tracks a single set within the active workout.
class ExerciseSetLog {
  ExerciseSetLog({
    required this.exerciseId,
    required this.setNumber,
    required this.targetReps,
    this.reps = 0,
    this.weight = 0,
    this.completed = false,
    this.isTimeBased = false,
    this.targetDurationSeconds = 0,
  }) : durationSecondsRemaining = targetDurationSeconds;

  final int exerciseId;
  final int setNumber;
  final int targetReps;
  int reps;
  double weight;
  bool completed;
  final bool isTimeBased;
  final int targetDurationSeconds;
  int durationSecondsRemaining;
}

/// Holds an exercise with its planned config and mutable set logs.
class WorkoutExerciseEntry {
  WorkoutExerciseEntry({
    required this.exercise,
    required this.muscleGroup,
    required this.plannedSets,
    required this.plannedReps,
    required this.restSeconds,
    required this.setLogs,
    this.isTimeBased = false,
    this.durationSeconds = 0,
  });

  final Exercise exercise;
  final MuscleGroup muscleGroup;
  final int plannedSets;
  final int plannedReps;
  final int restSeconds;
  final List<ExerciseSetLog> setLogs;
  final bool isTimeBased;
  final int durationSeconds;

  int get completedSets => setLogs.where((s) => s.completed).length;
  bool get allSetsComplete => completedSets == plannedSets;
}

class WorkoutSessionRepository {
  const WorkoutSessionRepository({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  /// Creates a new workout session tied to a plan day.
  Future<int> startSession({int? planDayId}) async {
    final now = DateTime.now();
    return _db.workoutSessionDao.insertSession(
      WorkoutSessionsCompanion(
        planDayId: Value(planDayId),
        date: Value(now),
        startTime: Value(now),
      ),
    );
  }

  /// Finishes a session and saves duration.
  Future<void> finishSession(int sessionId) async {
    final session = await _db.workoutSessionDao.getById(sessionId);
    final now = DateTime.now();
    final duration = now.difference(session.startTime).inMinutes;
    await _db.workoutSessionDao.updateSession(
      session.copyWith(
        endTime: Value(now),
        durationMinutes: duration,
        completed: true,
      ),
    );
  }

  /// Saves a completed set log to the database.
  Future<int> logSet({
    required int sessionId,
    required int exerciseId,
    required int setNumber,
    required int reps,
    required double weight,
    int durationSeconds = 0,
  }) {
    return _db.workoutSessionDao.insertLog(
      SessionExerciseLogsCompanion(
        sessionId: Value(sessionId),
        exerciseId: Value(exerciseId),
        setNumber: Value(setNumber),
        reps: Value(reps),
        weight: Value(weight),
        completed: const Value(true),
        durationSeconds: Value(durationSeconds),
      ),
    );
  }

  /// Builds a list of workout exercise entries from a plan day.
  Future<List<WorkoutExerciseEntry>> buildExercisesFromPlanDay(
    int planDayId,
  ) async {
    final planExercises = await _db.trainingPlanDao.getExercisesForDay(
      planDayId,
    );
    final entries = <WorkoutExerciseEntry>[];

    for (final pe in planExercises) {
      final exercise =
          await (_db.select(_db.exercises)
            ..where((e) => e.id.equals(pe.exerciseId))).getSingle();
      final muscleGroup =
          await (_db.select(_db.muscleGroups)
            ..where((mg) => mg.id.equals(exercise.muscleGroupId))).getSingle();

      final setLogs = List.generate(
        pe.sets,
        (i) => ExerciseSetLog(
          exerciseId: exercise.id,
          setNumber: i + 1,
          targetReps: pe.reps,
          reps: pe.reps,
          isTimeBased: exercise.isTimeBased,
          targetDurationSeconds: pe.durationSeconds,
        ),
      );

      entries.add(
        WorkoutExerciseEntry(
          exercise: exercise,
          muscleGroup: muscleGroup,
          plannedSets: pe.sets,
          plannedReps: pe.reps,
          restSeconds: pe.restSeconds,
          setLogs: setLogs,
          isTimeBased: exercise.isTimeBased,
          durationSeconds: pe.durationSeconds,
        ),
      );
    }
    return entries;
  }

  Future<List<WorkoutSession>> getAllSessions() =>
      _db.workoutSessionDao.getAllSessions();

  Stream<List<WorkoutSession>> watchAllSessions() =>
      _db.workoutSessionDao.watchAllSessions();

  Future<List<WorkoutSession>> getSessionsByDateRange(
    DateTime start,
    DateTime end,
  ) => _db.workoutSessionDao.getSessionsByDateRange(start, end);

  Future<List<SessionExerciseLog>> getLogsForSession(int sessionId) =>
      _db.workoutSessionDao.getLogsForSession(sessionId);

  /// Returns the user ID associated with a session's plan day.
  Future<int?> getSessionUserId(int sessionId) async {
    final session = await _db.workoutSessionDao.getById(sessionId);
    if (session.planDayId == null) return null;
    final day =
        await (_db.select(_db.planDays)
          ..where((d) => d.id.equals(session.planDayId!))).getSingleOrNull();
    if (day == null) return null;
    final plan =
        await (_db.select(_db.trainingPlans)
          ..where((p) => p.id.equals(day.planId))).getSingleOrNull();
    return plan?.userId;
  }

  /// Calculates current workout streak (consecutive days).
  Future<int> getCurrentStreak() async {
    final sessions = await _db.workoutSessionDao.getAllSessions();
    final completed = sessions.where((s) => s.completed).toList();
    if (completed.isEmpty) return 1;

    final today = DateTime.now();
    final todayNorm = DateTime(today.year, today.month, today.day);
    final dates =
        completed
            .map((s) => DateTime(s.date.year, s.date.month, s.date.day))
            .toSet()
            .toList()
          ..sort((a, b) => b.compareTo(a));

    // Include today in the streak
    if (!dates.contains(todayNorm)) {
      dates.insert(0, todayNorm);
    }

    int streak = 1;
    for (int i = 1; i < dates.length; i++) {
      final gap = dates[i - 1].difference(dates[i]).inDays;
      if (gap == 1) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }
}
