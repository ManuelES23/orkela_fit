import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../training_plan/presentation/bloc/training_plan_bloc.dart';

class TrainPage extends StatelessWidget {
  const TrainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return BlocBuilder<TrainingPlanBloc, TrainingPlanState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text(l10n.startWorkout)),
          body: switch (state.status) {
            TrainingPlanStatus.loading || TrainingPlanStatus.initial =>
              const Center(child: CircularProgressIndicator()),
            TrainingPlanStatus.empty => _EmptyState(l10n: l10n, theme: theme),
            TrainingPlanStatus.loaded ||
            TrainingPlanStatus.generating => _DaysList(state: state),
            TrainingPlanStatus.error => Center(
              child: Text(state.errorMessage ?? l10n.error),
            ),
          },
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.l10n, required this.theme});

  final dynamic l10n;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryGreen.withValues(alpha: 0.1),
              ),
              child: const Icon(
                Icons.fitness_center,
                size: 48,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.noPlanYet as String,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: AppColors.darkOnSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => context.go('/plan'),
              icon: const Icon(Icons.calendar_today),
              label: Text(l10n.trainingPlan as String),
            ),
          ],
        ),
      ),
    );
  }
}

class _DaysList extends StatelessWidget {
  const _DaysList({required this.state});

  final TrainingPlanState state;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Weekly progress card
        _WeeklyProgressCard(state: state),
        const SizedBox(height: 16),
        // Day cards
        ...List.generate(state.days.length, (index) {
          final day = state.days[index];
          final isCompleted = state.isDayCompleted(day.id);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _DayCard(
              dayNumber: day.orderIndex + 1,
              dayName: day.name,
              planId: state.activePlan!.id,
              dayId: day.id,
              dayIndex: index,
              isCompleted: isCompleted,
            ),
          );
        }),
      ],
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({
    required this.dayNumber,
    required this.dayName,
    required this.planId,
    required this.dayId,
    required this.dayIndex,
    required this.isCompleted,
  });

  final int dayNumber;
  final String dayName;
  final int planId;
  final int dayId;
  final int dayIndex;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap:
            isCompleted
                ? null
                : () {
                  context.go('/train/session', extra: dayId);
                },
        child: Opacity(
          opacity: isCompleted ? 0.6 : 1.0,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Day number badge
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color:
                        isCompleted
                            ? AppColors.primaryGreen.withValues(alpha: 0.3)
                            : AppColors.primaryGreen.withValues(alpha: 0.15),
                  ),
                  child: Center(
                    child:
                        isCompleted
                            ? const Icon(
                              Icons.check,
                              color: AppColors.primaryGreen,
                            )
                            : Text(
                              '$dayNumber',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryGreen,
                              ),
                            ),
                  ),
                ),
                const SizedBox(width: 16),
                // Day info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.planDay(dayNumber),
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isCompleted ? l10n.dayCompleted : dayName,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color:
                              isCompleted
                                  ? AppColors.primaryGreen
                                  : AppColors.darkOnSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                // Status icon
                Icon(
                  isCompleted ? Icons.check_circle : Icons.play_circle_outline,
                  color: AppColors.primaryGreen,
                  size: 28,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WeeklyProgressCard extends StatelessWidget {
  const _WeeklyProgressCard({required this.state});

  final TrainingPlanState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final total = state.days.length;
    final completed = state.completedDaysCount;
    final progress = total > 0 ? completed / total : 0.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryGreen.withValues(alpha: 0.15),
                  ),
                  child: Icon(
                    state.isWeekComplete
                        ? Icons.emoji_events
                        : Icons.directions_run,
                    color: AppColors.primaryGreen,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.isWeekComplete
                            ? l10n.weekComplete
                            : l10n.weeklyProgress,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.weekProgressCount(completed, total),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.darkOnSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: AppColors.darkSurfaceHigh,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.primaryGreen,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(total, (i) {
                final dayCompleted = state.isDayCompleted(state.days[i].id);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    dayCompleted
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    size: 20,
                    color:
                        dayCompleted
                            ? AppColors.primaryGreen
                            : AppColors.darkDisabled,
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
