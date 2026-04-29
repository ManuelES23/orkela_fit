import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../data/repositories/stats_repository.dart';
import '../../domain/services/level_service.dart';
import '../bloc/stats_bloc.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.stats)),
      body: BlocBuilder<StatsBloc, StatsState>(
        builder: (context, state) {
          return switch (state.status) {
            StatsStatus.initial || StatsStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            StatsStatus.loaded => _StatsContent(
              stats: state.stats!,
              userLevel: state.userLevel,
            ),
            StatsStatus.error => Center(
              child: Text(state.errorMessage ?? l10n.error),
            ),
          };
        },
      ),
    );
  }
}

class _StatsContent extends StatelessWidget {
  const _StatsContent({required this.stats, this.userLevel});

  final WorkoutStats stats;
  final UserLevel? userLevel;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (userLevel != null) ...[
          _LevelCard(userLevel: userLevel!)
              .animate()
              .fadeIn(duration: 600.ms)
              .slideY(begin: -0.1, end: 0, duration: 600.ms),
          const SizedBox(height: 16),
          _XpBreakdownCard(userLevel: userLevel!)
              .animate()
              .fadeIn(duration: 600.ms, delay: 100.ms)
              .slideY(begin: 0.1, end: 0, duration: 600.ms),
          const SizedBox(height: 16),
        ],
        _SummaryCards(
          stats: stats,
        ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
        const SizedBox(height: 16),
        _WeeklyChart(stats: stats)
            .animate()
            .fadeIn(duration: 600.ms, delay: 300.ms)
            .slideY(begin: 0.1, end: 0, duration: 600.ms),
        const SizedBox(height: 16),
        _PerformanceRadar(stats: stats)
            .animate()
            .fadeIn(duration: 600.ms, delay: 400.ms)
            .slideY(begin: 0.1, end: 0, duration: 600.ms),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Level Card
// ---------------------------------------------------------------------------

class _LevelCard extends StatelessWidget {
  const _LevelCard({required this.userLevel});

  final UserLevel userLevel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    final progress = LevelThresholds.progressToNextLevel(
      userLevel.currentLevel,
      userLevel.totalXp,
    );
    final xpToNext = LevelThresholds.xpToNextLevel(
      userLevel.currentLevel,
      userLevel.totalXp,
    );
    final titleKey = LevelThresholds.levelTitle(userLevel.currentLevel);
    final title = _localizedTitle(l10n, titleKey);
    final levelIcon = _levelIcon(userLevel.currentLevel);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.darkSurface,
              AppColors.primaryGreen.withValues(alpha: 0.08),
            ],
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                // Level badge
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.primaryGreen,
                        AppColors.primaryGreen.withValues(alpha: 0.6),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryGreen.withValues(alpha: 0.3),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(levelIcon, size: 24, color: AppColors.onPrimary),
                      Text(
                        '${userLevel.currentLevel}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppColors.onPrimary,
                          fontWeight: FontWeight.bold,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ).animate().scale(
                  begin: const Offset(0.5, 0.5),
                  end: const Offset(1.0, 1.0),
                  duration: 800.ms,
                  curve: Curves.elasticOut,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: AppColors.primaryGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.levelLabel(userLevel.currentLevel),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.darkOnSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${userLevel.totalXp} XP',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppColors.secondaryOrange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            // XP Progress bar
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.xpProgress,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.darkOnSurfaceVariant,
                      ),
                    ),
                    Text(
                      l10n.xpToNextLevel(xpToNext),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.darkOnSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: SizedBox(
                    height: 12,
                    child: Stack(
                      children: [
                        // Background
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.darkSurfaceHigh,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        // Progress
                        FractionallySizedBox(
                          widthFactor: progress,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.primaryGreen,
                                  AppColors.secondaryOrange,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(6),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryGreen.withValues(
                                    alpha: 0.4,
                                  ),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                          ),
                        ).animate().scaleX(
                          begin: 0,
                          end: 1,
                          duration: 1200.ms,
                          curve: Curves.easeOutCubic,
                          alignment: Alignment.centerLeft,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _levelIcon(int level) {
    if (level <= 5) return Icons.star_outline;
    if (level <= 10) return Icons.sports_mma;
    if (level <= 15) return Icons.shield_outlined;
    if (level <= 20) return Icons.emoji_events;
    if (level <= 30) return Icons.whatshot;
    return Icons.military_tech;
  }

  String _localizedTitle(dynamic l10n, String titleKey) {
    return switch (titleKey) {
      'rookie' => l10n.rankRookie,
      'fighter' => l10n.rankFighter,
      'warrior' => l10n.rankWarrior,
      'champion' => l10n.rankChampion,
      'legend' => l10n.rankLegend,
      'master' => l10n.rankMaster,
      _ => titleKey,
    };
  }
}

// ---------------------------------------------------------------------------
// XP Breakdown Card
// ---------------------------------------------------------------------------

class _XpBreakdownCard extends StatelessWidget {
  const _XpBreakdownCard({required this.userLevel});

  final UserLevel userLevel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.achievementsTitle,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _AchievementTile(
                    icon: Icons.fitness_center,
                    value: '${userLevel.workoutsCompleted}',
                    label: l10n.workoutsCompletedLabel,
                    color: AppColors.primaryGreen,
                  ),
                ),
                Expanded(
                  child: _AchievementTile(
                    icon: Icons.check_circle_outline,
                    value: '${userLevel.plansCompleted}',
                    label: l10n.plansCompletedLabel,
                    color: AppColors.secondaryOrange,
                  ),
                ),
                Expanded(
                  child: _AchievementTile(
                    icon: Icons.bolt,
                    value: '${userLevel.streakBestDays}',
                    label: l10n.bestStreakLabel,
                    color: AppColors.primaryGreen,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementTile extends StatelessWidget {
  const _AchievementTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.15),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppColors.darkOnSurfaceVariant,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Summary Cards
// ---------------------------------------------------------------------------

class _SummaryCards extends StatelessWidget {
  const _SummaryCards({required this.stats});

  final WorkoutStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.fitness_center,
                label: l10n.totalWorkouts,
                value: '${stats.totalWorkouts}',
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.bolt,
                label: l10n.currentStreak,
                value: '${stats.currentStreak}',
                subtitle: l10n.daysUnit,
                color: AppColors.secondaryOrange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.monitor_weight_outlined,
                label: l10n.totalVolume,
                value:
                    stats.totalVolumeKg >= 1000
                        ? '${(stats.totalVolumeKg / 1000).toStringAsFixed(1)}k'
                        : '${stats.totalVolumeKg.toInt()}',
                subtitle: l10n.volumeUnit,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.timer_outlined,
                label: l10n.avgDuration,
                value: '${stats.avgDurationMinutes}',
                subtitle: l10n.minUnit,
                color: AppColors.secondaryOrange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.local_fire_department,
                label: l10n.estimatedCalories,
                value:
                    stats.estimatedCalories >= 1000
                        ? '${(stats.estimatedCalories / 1000).toStringAsFixed(1)}k'
                        : '${stats.estimatedCalories}',
                subtitle: l10n.kcalUnit,
                color: AppColors.secondaryOrange,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.speed,
                label: l10n.avgVolumePerSession,
                value:
                    stats.totalWorkouts > 0
                        ? '${(stats.totalVolumeKg / stats.totalWorkouts).toInt()}'
                        : '0',
                subtitle: l10n.volumeUnit,
                color: AppColors.primaryGreen,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    this.subtitle,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppColors.darkOnSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(width: 4),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.darkOnSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Weekly Chart
// ---------------------------------------------------------------------------

class _WeeklyChart extends StatelessWidget {
  const _WeeklyChart({required this.stats});

  final WorkoutStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    final maxY =
        stats.weeklyWorkouts.isEmpty
            ? 7.0
            : (stats.weeklyWorkouts.reduce((a, b) => a > b ? a : b).toDouble() +
                    1)
                .clamp(4.0, 14.0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.workoutsPerWeek,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.last4Weeks,
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.darkOnSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  maxY: maxY,
                  alignment: BarChartAlignment.spaceAround,
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      tooltipRoundedRadius: 8,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${rod.toY.toInt()}',
                          theme.textTheme.bodySmall!.copyWith(
                            color: AppColors.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final weekNum = value.toInt() + 1;
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              l10n.weekAbbr(weekNum),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: AppColors.darkOnSurfaceVariant,
                              ),
                            ),
                          );
                        },
                        reservedSize: 28,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          if (value == value.roundToDouble() && value >= 0) {
                            return Text(
                              '${value.toInt()}',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: AppColors.darkDisabled,
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 1,
                    getDrawingHorizontalLine:
                        (value) => FlLine(
                          color: AppColors.darkOutline.withValues(alpha: 0.3),
                          strokeWidth: 0.5,
                        ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: List.generate(
                    stats.weeklyWorkouts.length,
                    (i) => BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: stats.weeklyWorkouts[i].toDouble(),
                          gradient:
                              i == stats.weeklyWorkouts.length - 1
                                  ? const LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      AppColors.primaryGreen,
                                      AppColors.secondaryOrange,
                                    ],
                                  )
                                  : null,
                          color:
                              i == stats.weeklyWorkouts.length - 1
                                  ? null
                                  : AppColors.primaryGreen.withValues(
                                    alpha: 0.5,
                                  ),
                          width: 28,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Performance Radar (visual overview using custom paint)
// ---------------------------------------------------------------------------

class _PerformanceRadar extends StatelessWidget {
  const _PerformanceRadar({required this.stats});

  final WorkoutStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    // Normalize metrics to 0.0 - 1.0
    final consistency =
        stats.weeklyWorkouts.isNotEmpty
            ? (stats.weeklyWorkouts.last / 7.0).clamp(0.0, 1.0)
            : 0.0;
    final streakScore = (stats.currentStreak / 14.0).clamp(0.0, 1.0);
    final volumeScore = (stats.totalVolumeKg / 50000.0).clamp(0.0, 1.0);
    final endurance = (stats.avgDurationMinutes / 90.0).clamp(0.0, 1.0);
    final dedication = (stats.totalWorkouts / 100.0).clamp(0.0, 1.0);

    final labels = [
      l10n.radarConsistency,
      l10n.radarStreak,
      l10n.radarVolume,
      l10n.radarEndurance,
      l10n.radarDedication,
    ];
    final values = [
      consistency,
      streakScore,
      volumeScore,
      endurance,
      dedication,
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.performanceOverview,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: CustomPaint(
                size: const Size(double.infinity, 220),
                painter: _RadarPainter(
                  values: values,
                  labels: labels,
                  textStyle: theme.textTheme.labelSmall!.copyWith(
                    color: AppColors.darkOnSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  _RadarPainter({
    required this.values,
    required this.labels,
    required this.textStyle,
  });

  final List<double> values;
  final List<String> labels;
  final TextStyle textStyle;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 24;
    final sides = values.length;
    final angleStep = (2 * math.pi) / sides;
    final startAngle = -math.pi / 2;

    // Draw grid rings
    final gridPaint =
        Paint()
          ..color = AppColors.darkOutline.withValues(alpha: 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.5;

    for (int ring = 1; ring <= 4; ring++) {
      final r = radius * ring / 4;
      final path = Path();
      for (int i = 0; i <= sides; i++) {
        final angle = startAngle + angleStep * (i % sides);
        final point = Offset(
          center.dx + r * math.cos(angle),
          center.dy + r * math.sin(angle),
        );
        if (i == 0) {
          path.moveTo(point.dx, point.dy);
        } else {
          path.lineTo(point.dx, point.dy);
        }
      }
      path.close();
      canvas.drawPath(path, gridPaint);
    }

    // Draw axis lines
    for (int i = 0; i < sides; i++) {
      final angle = startAngle + angleStep * i;
      final end = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.drawLine(center, end, gridPaint);
    }

    // Draw data polygon
    final dataPath = Path();
    final dataPaint =
        Paint()
          ..color = AppColors.primaryGreen.withValues(alpha: 0.3)
          ..style = PaintingStyle.fill;
    final dataStrokePaint =
        Paint()
          ..color = AppColors.primaryGreen
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2;

    for (int i = 0; i <= sides; i++) {
      final angle = startAngle + angleStep * (i % sides);
      final value = values[i % sides];
      final r = radius * value;
      final point = Offset(
        center.dx + r * math.cos(angle),
        center.dy + r * math.sin(angle),
      );
      if (i == 0) {
        dataPath.moveTo(point.dx, point.dy);
      } else {
        dataPath.lineTo(point.dx, point.dy);
      }
    }
    dataPath.close();
    canvas.drawPath(dataPath, dataPaint);
    canvas.drawPath(dataPath, dataStrokePaint);

    // Draw data points
    final dotPaint =
        Paint()
          ..color = AppColors.primaryGreen
          ..style = PaintingStyle.fill;

    for (int i = 0; i < sides; i++) {
      final angle = startAngle + angleStep * i;
      final value = values[i];
      final r = radius * value;
      final point = Offset(
        center.dx + r * math.cos(angle),
        center.dy + r * math.sin(angle),
      );
      canvas.drawCircle(point, 4, dotPaint);
    }

    // Draw labels
    for (int i = 0; i < sides; i++) {
      final angle = startAngle + angleStep * i;
      final labelR = radius + 16;
      final point = Offset(
        center.dx + labelR * math.cos(angle),
        center.dy + labelR * math.sin(angle),
      );

      final textSpan = TextSpan(text: labels[i], style: textStyle);
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      )..layout();

      final offset = Offset(
        point.dx - textPainter.width / 2,
        point.dy - textPainter.height / 2,
      );
      textPainter.paint(canvas, offset);
    }
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) {
    return oldDelegate.values != values;
  }
}
