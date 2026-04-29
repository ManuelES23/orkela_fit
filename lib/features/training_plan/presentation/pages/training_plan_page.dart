import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orkela_fit/core/database/app_database.dart';
import 'package:orkela_fit/core/l10n/app_localizations.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/utils/exercise_l10n.dart';
import '../../../../core/utils/exercise_video.dart';
import '../../../../core/utils/icon_mapper.dart';
import '../../data/repositories/training_plan_repository.dart';
import '../bloc/training_plan_bloc.dart';

class TrainingPlanPage extends StatelessWidget {
  const TrainingPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.trainingPlan)),
      body: BlocBuilder<TrainingPlanBloc, TrainingPlanState>(
        builder: (context, state) {
          return switch (state.status) {
            TrainingPlanStatus.initial || TrainingPlanStatus.loading =>
              const Center(child: CircularProgressIndicator()),
            TrainingPlanStatus.generating => const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Generating...'),
                ],
              ),
            ),
            TrainingPlanStatus.empty => _EmptyPlanView(l10n: l10n),
            TrainingPlanStatus.loaded => _PlanContent(state: state, l10n: l10n),
            TrainingPlanStatus.error => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.error,
                  ),
                  const SizedBox(height: 16),
                  Text(state.errorMessage ?? ''),
                ],
              ),
            ),
          };
        },
      ),
    );
  }
}

class _EmptyPlanView extends StatelessWidget {
  const _EmptyPlanView({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                Icons.calendar_today,
                size: 48,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.noPlanYet,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: AppColors.darkOnSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: () {
                context.read<TrainingPlanBloc>().add(
                  const TrainingPlanGenerated(),
                );
              },
              icon: const Icon(Icons.auto_awesome),
              label: Text(l10n.generatePlan),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanContent extends StatelessWidget {
  const _PlanContent({required this.state, required this.l10n});

  final TrainingPlanState state;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final plan = state.activePlan!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Plan header
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.currentPlan,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.primaryGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      plan.name,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  context.read<TrainingPlanBloc>().add(
                    const TrainingPlanGenerated(),
                  );
                },
                icon: const Icon(Icons.refresh),
                tooltip: l10n.regeneratePlan,
              ),
            ],
          ),
        ),
        // Day tabs
        if (state.days.isNotEmpty)
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: state.days.length,
              itemBuilder: (context, index) {
                final isSelected = index == state.selectedDayIndex;
                final day = state.days[index];
                final isCompleted = state.isDayCompleted(day.id);

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    avatar:
                        isCompleted
                            ? const Icon(
                              Icons.check_circle,
                              size: 18,
                              color: AppColors.primaryGreen,
                            )
                            : null,
                    label: Text(l10n.planDay(index + 1)),
                    selected: isSelected,
                    onSelected: (_) {
                      context.read<TrainingPlanBloc>().add(
                        TrainingPlanDaySelected(
                          planId: plan.id,
                          dayIndex: index,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        // Day name
        if (state.selectedDay != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text(
              _dayLabel(l10n, state.selectedDay!.name),
              style: theme.textTheme.titleMedium?.copyWith(
                color: AppColors.darkOnSurfaceVariant,
              ),
            ),
          ),
        // Exercises list
        Expanded(
          child:
              state.dayExercises.isEmpty
                  ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.fitness_center,
                          size: 48,
                          color: AppColors.darkDisabled,
                        ),
                        if (state.selectedDay != null) ...[
                          const SizedBox(height: 16),
                          _AddExerciseButton(planDayId: state.selectedDay!.id),
                        ],
                      ],
                    ),
                  )
                  : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: state.dayExercises.length + 1,
                    itemBuilder: (context, index) {
                      if (index == state.dayExercises.length) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: _AddExerciseButton(
                            planDayId: state.selectedDay!.id,
                          ),
                        );
                      }
                      final item = state.dayExercises[index];
                      return _ExerciseCard(
                        item: item,
                        index: index,
                        l10n: l10n,
                      );
                    },
                  ),
        ),
      ],
    );
  }

  String _dayLabel(AppLocalizations l10n, String name) {
    // name is stored as "muscle_chest + muscle_back" etc.
    final parts = name.split(' + ');
    return parts
        .map((key) => localizedMuscleGroupName(l10n, key.trim()))
        .join(' + ');
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({
    required this.item,
    required this.index,
    required this.l10n,
  });

  final PlanExerciseWithDetails item;
  final int index;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pe = item.planExercise;
    final exercise = item.exercise;
    final muscleGroupName = localizedMuscleGroupName(
      l10n,
      item.muscleGroup.nameKey,
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryGreen.withValues(alpha: 0.15),
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppColors.primaryGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizedExerciseName(l10n, exercise.nameKey),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(
                            iconDataFromName(item.muscleGroup.iconName),
                            size: 14,
                            color: AppColors.secondaryOrange,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            muscleGroupName,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.secondaryOrange,
                            ),
                          ),
                          const SizedBox(width: 8),
                          _DifficultyIndicator(
                            difficulty: exercise.difficulty,
                            l10n: l10n,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Video tutorial button
                IconButton(
                  onPressed: () => launchExerciseVideo(exercise.nameKey),
                  icon: const Icon(Icons.play_circle_outline),
                  tooltip: l10n.watchTutorial,
                  iconSize: 20,
                  color: AppColors.secondaryOrange,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                  padding: EdgeInsets.zero,
                ),
                // Swap button for all exercises
                IconButton(
                  onPressed: () {
                    context.read<TrainingPlanBloc>().add(
                      TrainingPlanExerciseSwapped(planExerciseId: pe.id),
                    );
                  },
                  icon: const Icon(Icons.swap_horiz),
                  tooltip: l10n.swapExercise,
                  iconSize: 20,
                  color: AppColors.darkOnSurfaceVariant,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                  padding: EdgeInsets.zero,
                ),
                // Remove button for all exercises
                IconButton(
                  onPressed: () {
                    context.read<TrainingPlanBloc>().add(
                      TrainingPlanExerciseRemoved(planExerciseId: pe.id),
                    );
                  },
                  icon: const Icon(Icons.delete_outline),
                  tooltip: l10n.removeExercise,
                  iconSize: 20,
                  color: AppColors.error,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _MetricChip(
                  icon: Icons.repeat,
                  label: l10n.exerciseSets(pe.sets),
                ),
                const SizedBox(width: 8),
                if (item.exercise.isTimeBased && pe.durationSeconds > 0)
                  _MetricChip(
                    icon: Icons.timer,
                    label: l10n.exerciseDurationSeconds(pe.durationSeconds),
                  )
                else
                  _MetricChip(
                    icon: Icons.tag,
                    label: l10n.exerciseReps(pe.reps),
                  ),
                const SizedBox(width: 8),
                _MetricChip(
                  icon: Icons.timer,
                  label: l10n.exerciseRest(pe.restSeconds),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.darkSurfaceHigh,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.darkOnSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.darkOnSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _AddExerciseButton extends StatelessWidget {
  const _AddExerciseButton({required this.planDayId});

  final int planDayId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return OutlinedButton.icon(
      onPressed: () => _showExercisePicker(context),
      icon: const Icon(Icons.add),
      label: Text(l10n.addExercise),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryGreen,
        side: const BorderSide(color: AppColors.primaryGreen),
        minimumSize: const Size.fromHeight(48),
      ),
    );
  }

  Future<void> _showExercisePicker(BuildContext context) async {
    final repo = context.read<TrainingPlanRepository>();
    final bloc = context.read<TrainingPlanBloc>();
    final l10n = context.l10n;
    final available = await repo.getAvailableExercises();

    if (!context.mounted) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return DraggableScrollableSheet(
          initialChildSize: 0.75,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (sheetContext, scrollController) {
            return _ExercisePickerSheet(
              exercises: available,
              planDayId: planDayId,
              bloc: bloc,
              l10n: l10n,
              scrollController: scrollController,
            );
          },
        );
      },
    );
  }
}

class _ExercisePickerSheet extends StatefulWidget {
  const _ExercisePickerSheet({
    required this.exercises,
    required this.planDayId,
    required this.bloc,
    required this.l10n,
    required this.scrollController,
  });

  final List<({Exercise exercise, MuscleGroup muscleGroup})> exercises;
  final int planDayId;
  final TrainingPlanBloc bloc;
  final AppLocalizations l10n;
  final ScrollController scrollController;

  @override
  State<_ExercisePickerSheet> createState() => _ExercisePickerSheetState();
}

class _ExercisePickerSheetState extends State<_ExercisePickerSheet> {
  int? _selectedGroupId;

  List<({Exercise exercise, MuscleGroup muscleGroup})> get _filtered {
    if (_selectedGroupId == null) return widget.exercises;
    return widget.exercises
        .where((e) => e.exercise.muscleGroupId == _selectedGroupId)
        .toList();
  }

  List<MuscleGroup> get _muscleGroups {
    final seen = <int>{};
    final groups = <MuscleGroup>[];
    for (final e in widget.exercises) {
      if (seen.add(e.muscleGroup.id)) {
        groups.add(e.muscleGroup);
      }
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = widget.l10n;
    final filtered = _filtered;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              const Icon(Icons.add_circle, color: AppColors.primaryGreen),
              const SizedBox(width: 8),
              Text(
                l10n.addExercise,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        // Muscle group filter chips
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: FilterChip(
                  label: Text(l10n.muscleGroupFullBody),
                  selected: _selectedGroupId == null,
                  onSelected: (_) => setState(() => _selectedGroupId = null),
                ),
              ),
              ..._muscleGroups.map(
                (mg) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(localizedMuscleGroupName(l10n, mg.nameKey)),
                    selected: _selectedGroupId == mg.id,
                    onSelected: (_) => setState(() => _selectedGroupId = mg.id),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(),
        Expanded(
          child: ListView.builder(
            controller: widget.scrollController,
            itemCount: filtered.length,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (context, index) {
              final item = filtered[index];
              return _ExercisePickerTile(
                exercise: item.exercise,
                muscleGroup: item.muscleGroup,
                l10n: l10n,
                onTap: () {
                  widget.bloc.add(
                    TrainingPlanExerciseAdded(
                      planDayId: widget.planDayId,
                      exerciseId: item.exercise.id,
                      sets: 3,
                      reps: item.exercise.isTimeBased ? 1 : 12,
                      restSeconds: 60,
                      durationSeconds: item.exercise.isTimeBased ? 30 : 0,
                    ),
                  );
                  Navigator.pop(context);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ExercisePickerTile extends StatelessWidget {
  const _ExercisePickerTile({
    required this.exercise,
    required this.muscleGroup,
    required this.l10n,
    required this.onTap,
  });

  final Exercise exercise;
  final MuscleGroup muscleGroup;
  final AppLocalizations l10n;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.secondaryOrange.withValues(alpha: 0.15),
        ),
        child: Icon(
          iconDataFromName(muscleGroup.iconName),
          color: AppColors.secondaryOrange,
          size: 20,
        ),
      ),
      title: Text(
        localizedExerciseName(l10n, exercise.nameKey),
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Row(
        children: [
          Text(
            localizedMuscleGroupName(l10n, muscleGroup.nameKey),
            style: theme.textTheme.labelSmall?.copyWith(
              color: AppColors.secondaryOrange,
            ),
          ),
          const SizedBox(width: 8),
          _DifficultyIndicator(difficulty: exercise.difficulty, l10n: l10n),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () => launchExerciseVideo(exercise.nameKey),
            icon: const Icon(Icons.play_circle_outline, size: 20),
            color: AppColors.secondaryOrange,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            padding: EdgeInsets.zero,
            tooltip: l10n.watchTutorial,
          ),
          const Icon(Icons.add_circle_outline, color: AppColors.primaryGreen),
        ],
      ),
    );
  }
}

class _DifficultyIndicator extends StatelessWidget {
  const _DifficultyIndicator({required this.difficulty, required this.l10n});

  final int difficulty;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final color = switch (difficulty) {
      1 => AppColors.primaryGreen,
      2 => AppColors.secondaryOrange,
      _ => AppColors.error,
    };
    final label = switch (difficulty) {
      1 => l10n.difficultyBeginner,
      2 => l10n.difficultyIntermediate,
      _ => l10n.difficultyAdvanced,
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(3, (i) {
          return Icon(
            i < difficulty ? Icons.circle : Icons.circle_outlined,
            size: 8,
            color: i < difficulty ? color : AppColors.darkDisabled,
          );
        }),
        const SizedBox(width: 4),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: color, fontSize: 10),
        ),
      ],
    );
  }
}
