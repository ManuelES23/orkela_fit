import 'package:orkela_fit/core/database/app_database.dart';

/// Aggregated workout statistics.
class WorkoutStats {
  const WorkoutStats({
    required this.totalWorkouts,
    required this.currentStreak,
    required this.totalVolumeKg,
    required this.avgDurationMinutes,
    required this.weeklyWorkouts,
    required this.estimatedCalories,
  });

  final int totalWorkouts;
  final int currentStreak;
  final double totalVolumeKg;
  final int avgDurationMinutes;

  /// Workouts per week for the last 4 weeks, ordered oldest first.
  final List<int> weeklyWorkouts;

  /// Estimated total calories burned across all completed workouts.
  final int estimatedCalories;
}

class StatsRepository {
  const StatsRepository({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  Future<WorkoutStats> getStats() async {
    final sessions = await _db.workoutSessionDao.getAllSessions();
    final completed = sessions.where((s) => s.completed).toList();

    final totalWorkouts = completed.length;

    // Average duration
    final avgDuration =
        totalWorkouts > 0
            ? (completed.fold<int>(0, (sum, s) => sum + s.durationMinutes) /
                    totalWorkouts)
                .round()
            : 0;

    // Total volume from logs + calorie estimation
    double totalVolume = 0;
    int totalCalories = 0;
    for (final session in completed) {
      final logs = await _db.workoutSessionDao.getLogsForSession(session.id);
      for (final log in logs) {
        totalVolume += log.reps * log.weight;
      }
      // Estimate: ~5-8 kcal per minute of strength training
      // Using 6 kcal/min as average for moderate intensity
      totalCalories += (session.durationMinutes * 6);
    }

    // Current streak (consecutive days with at least one completed session)
    final streak = _calculateStreak(completed);

    // Weekly workouts (last 4 weeks)
    final weeklyWorkouts = _calculateWeeklyWorkouts(completed);

    return WorkoutStats(
      totalWorkouts: totalWorkouts,
      currentStreak: streak,
      totalVolumeKg: totalVolume,
      avgDurationMinutes: avgDuration,
      weeklyWorkouts: weeklyWorkouts,
      estimatedCalories: totalCalories,
    );
  }

  int _calculateStreak(List<WorkoutSession> completed) {
    if (completed.isEmpty) return 0;

    final today = DateTime.now();
    final todayNorm = DateTime(today.year, today.month, today.day);

    // Unique training dates sorted descending
    final dates =
        completed
            .map((s) => DateTime(s.date.year, s.date.month, s.date.day))
            .toSet()
            .toList()
          ..sort((a, b) => b.compareTo(a));

    // Must start from today or yesterday
    final first = dates.first;
    final diff = todayNorm.difference(first).inDays;
    if (diff > 1) return 0;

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

  List<int> _calculateWeeklyWorkouts(List<WorkoutSession> completed) {
    final now = DateTime.now();
    final result = <int>[];

    for (int w = 3; w >= 0; w--) {
      final weekStart = now.subtract(Duration(days: now.weekday - 1 + w * 7));
      final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
      final end = start.add(const Duration(days: 7));

      final count =
          completed
              .where((s) => !s.date.isBefore(start) && s.date.isBefore(end))
              .length;
      result.add(count);
    }

    return result;
  }
}
