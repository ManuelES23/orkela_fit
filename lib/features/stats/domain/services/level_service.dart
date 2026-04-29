import 'dart:math';

import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';

/// XP rewards for different actions.
abstract final class XpRewards {
  static const int workoutCompleted = 100;
  static const int planWeekCompleted = 250;
  static const int streakBonus3Days = 50;
  static const int streakBonus7Days = 150;
  static const int streakBonus14Days = 300;
  static const int perSetCompleted = 5;
  static const int perMinuteWorked = 2;
}

/// Level thresholds: XP needed to reach level N.
/// Formula: level N requires N^2 * 100 XP total.
/// E.g. Level 2 = 400, Level 3 = 900, Level 5 = 2500, Level 10 = 10000
abstract final class LevelThresholds {
  static int xpForLevel(int level) => level * level * 100;

  static int xpToNextLevel(int currentLevel, int currentXp) {
    final needed = xpForLevel(currentLevel + 1);
    return max(0, needed - currentXp);
  }

  static double progressToNextLevel(int currentLevel, int totalXp) {
    final currentLevelXp = xpForLevel(currentLevel);
    final nextLevelXp = xpForLevel(currentLevel + 1);
    final range = nextLevelXp - currentLevelXp;
    if (range <= 0) return 1.0;
    final progress = (totalXp - currentLevelXp) / range;
    return progress.clamp(0.0, 1.0);
  }

  static int levelFromTotalXp(int totalXp) {
    var level = 1;
    while (xpForLevel(level + 1) <= totalXp) {
      level++;
    }
    return level;
  }

  /// Returns the title for a given level.
  static String levelTitle(int level) {
    if (level <= 5) return 'rookie';
    if (level <= 10) return 'fighter';
    if (level <= 15) return 'warrior';
    if (level <= 20) return 'champion';
    if (level <= 30) return 'legend';
    return 'master';
  }
}

/// Service that manages XP and leveling.
class LevelService {
  const LevelService({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  /// Exposes the database for profile lookups.
  AppDatabase get db => _db;

  /// Gets or creates the user level record.
  /// Safe for concurrent calls — duplicate inserts are caught gracefully.
  Future<UserLevel> getOrCreateLevel(int userId) async {
    var existing = await _db.userLevelDao.getByUserId(userId);
    if (existing != null) return existing;

    try {
      await _db.userLevelDao.insertLevel(
        UserLevelsCompanion(userId: Value(userId)),
      );
    } catch (_) {
      // Concurrent insert from another caller — safe to ignore.
    }
    return (await _db.userLevelDao.getByUserId(userId))!;
  }

  /// Awards XP for completing a workout session.
  /// Returns the updated level record and whether a level-up occurred.
  Future<({UserLevel level, bool leveledUp, int xpEarned})> awardWorkoutXp({
    required int userId,
    required int durationMinutes,
    required int setsCompleted,
    required int currentStreak,
  }) async {
    final userLevel = await getOrCreateLevel(userId);
    final oldLevel = userLevel.currentLevel;

    // Calculate XP
    var xpEarned = XpRewards.workoutCompleted;
    xpEarned += setsCompleted * XpRewards.perSetCompleted;
    xpEarned += durationMinutes * XpRewards.perMinuteWorked;

    // Streak bonuses
    if (currentStreak >= 14) {
      xpEarned += XpRewards.streakBonus14Days;
    } else if (currentStreak >= 7) {
      xpEarned += XpRewards.streakBonus7Days;
    } else if (currentStreak >= 3) {
      xpEarned += XpRewards.streakBonus3Days;
    }

    final newTotalXp = userLevel.totalXp + xpEarned;
    final newLevel = LevelThresholds.levelFromTotalXp(newTotalXp);
    final leveledUp = newLevel > oldLevel;

    // Update best streak if current is higher
    final bestStreak =
        currentStreak > userLevel.streakBestDays
            ? currentStreak
            : userLevel.streakBestDays;

    await _db.userLevelDao.updateLevel(
      userLevel.copyWith(
        currentLevel: newLevel,
        currentXp: newTotalXp - LevelThresholds.xpForLevel(newLevel),
        totalXp: newTotalXp,
        workoutsCompleted: userLevel.workoutsCompleted + 1,
        streakBestDays: bestStreak,
        lastWorkoutDate: Value(DateTime.now()),
        updatedAt: DateTime.now(),
      ),
    );

    final updated = await _db.userLevelDao.getByUserId(userId);
    return (level: updated!, leveledUp: leveledUp, xpEarned: xpEarned);
  }

  /// Awards XP for completing a full week of training.
  Future<void> awardPlanCompletionXp(int userId) async {
    final userLevel = await getOrCreateLevel(userId);
    final newTotalXp = userLevel.totalXp + XpRewards.planWeekCompleted;
    final newLevel = LevelThresholds.levelFromTotalXp(newTotalXp);

    await _db.userLevelDao.updateLevel(
      userLevel.copyWith(
        currentLevel: newLevel,
        currentXp: newTotalXp - LevelThresholds.xpForLevel(newLevel),
        totalXp: newTotalXp,
        plansCompleted: userLevel.plansCompleted + 1,
        updatedAt: DateTime.now(),
      ),
    );
  }

  /// Returns difficulty scaling multiplier based on level.
  /// Higher levels get more sets/reps/harder exercises.
  ({int bonusSets, int bonusReps, int maxDifficulty}) getDifficultyScaling(
    int level,
  ) {
    final bonusSets = (level ~/ 5);
    final bonusReps = (level ~/ 3);
    final maxDifficulty = switch (level) {
      < 5 => 1,
      < 10 => 2,
      _ => 3,
    };
    return (
      bonusSets: bonusSets.clamp(0, 3),
      bonusReps: bonusReps.clamp(0, 5),
      maxDifficulty: maxDifficulty,
    );
  }
}
