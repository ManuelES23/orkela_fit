import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/l10n_extension.dart';

class WorkoutCompletePage extends StatelessWidget {
  const WorkoutCompletePage({
    super.key,
    required this.elapsedSeconds,
    required this.completedSets,
    required this.totalSets,
    required this.xpEarned,
    required this.estimatedCalories,
    required this.leveledUp,
    required this.newLevel,
    required this.onContinue,
  });

  final int elapsedSeconds;
  final int completedSets;
  final int totalSets;
  final int xpEarned;
  final int estimatedCalories;
  final bool leveledUp;
  final int newLevel;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final durationMin = elapsedSeconds ~/ 60;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              const SizedBox(height: 24),
              // Trophy icon with animation
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primaryGreen.withValues(alpha: 0.2),
                      AppColors.secondaryOrange.withValues(alpha: 0.2),
                    ],
                  ),
                ),
                child: const Icon(
                  Icons.emoji_events,
                  size: 64,
                  color: AppColors.secondaryOrange,
                ),
              ).animate().scale(
                begin: const Offset(0, 0),
                end: const Offset(1, 1),
                duration: 600.ms,
                curve: Curves.elasticOut,
              ),
              const SizedBox(height: 24),
              // Title
              Text(
                    l10n.workoutCompleteTitle,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryGreen,
                    ),
                    textAlign: TextAlign.center,
                  )
                  .animate()
                  .fadeIn(delay: 300.ms, duration: 400.ms)
                  .slideY(begin: 0.3, end: 0),
              const SizedBox(height: 32),
              // XP earned card
              _XpCard(xpEarned: xpEarned)
                  .animate()
                  .fadeIn(delay: 500.ms, duration: 400.ms)
                  .slideX(begin: -0.2, end: 0),
              if (leveledUp) ...[
                const SizedBox(height: 16),
                _LevelUpBanner(newLevel: newLevel)
                    .animate()
                    .fadeIn(delay: 700.ms, duration: 400.ms)
                    .shimmer(delay: 1000.ms, duration: 1500.ms),
              ],
              const SizedBox(height: 24),
              // Summary title
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.workoutSummaryTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ).animate().fadeIn(delay: 800.ms, duration: 400.ms),
              const SizedBox(height: 12),
              // Stats grid
              Row(
                    children: [
                      Expanded(
                        child: _StatTile(
                          icon: Icons.timer_outlined,
                          label: l10n.durationLabel,
                          value: l10n.minutesShort(durationMin),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatTile(
                          icon: Icons.repeat,
                          label: l10n.setsCompletedLabel,
                          value: '$completedSets / $totalSets',
                        ),
                      ),
                    ],
                  )
                  .animate()
                  .fadeIn(delay: 900.ms, duration: 400.ms)
                  .slideY(begin: 0.2, end: 0),
              const SizedBox(height: 12),
              Row(
                    children: [
                      Expanded(
                        child: _StatTile(
                          icon: Icons.local_fire_department,
                          label: l10n.caloriesBurnedLabel,
                          value: l10n.kcalValue(estimatedCalories),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatTile(
                          icon: Icons.star,
                          label: l10n.xpGainedLabel,
                          value: '+$xpEarned XP',
                        ),
                      ),
                    ],
                  )
                  .animate()
                  .fadeIn(delay: 1000.ms, duration: 400.ms)
                  .slideY(begin: 0.2, end: 0),
              const SizedBox(height: 40),
              // Continue button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: onContinue,
                  icon: const Icon(Icons.check_circle),
                  label: Text(l10n.continueButton),
                ),
              ).animate().fadeIn(delay: 1200.ms, duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _XpCard extends StatelessWidget {
  const _XpCard({required this.xpEarned});

  final int xpEarned;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Card(
      color: AppColors.primaryGreen.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.primaryGreen.withValues(alpha: 0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryGreen.withValues(alpha: 0.2),
              ),
              child: const Icon(
                Icons.bolt,
                size: 28,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.xpGainedLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppColors.darkOnSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '+$xpEarned XP',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LevelUpBanner extends StatelessWidget {
  const _LevelUpBanner({required this.newLevel});

  final int newLevel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Card(
      color: AppColors.secondaryOrange.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: AppColors.secondaryOrange.withValues(alpha: 0.3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(
          children: [
            const Icon(
              Icons.arrow_upward,
              size: 32,
              color: AppColors.secondaryOrange,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l10n.levelUpCongrats(newLevel),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.secondaryOrange,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 28, color: AppColors.primaryGreen),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppColors.darkOnSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
