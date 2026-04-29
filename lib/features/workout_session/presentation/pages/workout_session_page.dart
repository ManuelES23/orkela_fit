import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/utils/exercise_l10n.dart';
import '../../../../core/utils/exercise_video.dart';
import '../../../../core/utils/icon_mapper.dart';
import '../../data/repositories/workout_session_repository.dart';
import '../bloc/workout_session_bloc.dart';
import 'workout_complete_page.dart';

class WorkoutSessionPage extends StatelessWidget {
  const WorkoutSessionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<WorkoutSessionBloc, WorkoutSessionState>(
      builder: (context, state) {
        return switch (state.status) {
          WorkoutStatus.idle => _IdleView(l10n: l10n),
          WorkoutStatus.loading => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          WorkoutStatus.active ||
          WorkoutStatus.resting => _ActiveWorkoutView(state: state),
          WorkoutStatus.completed => WorkoutCompletePage(
            elapsedSeconds: state.elapsedSeconds,
            completedSets: state.completedSets,
            totalSets: state.totalSets,
            xpEarned: state.xpEarned,
            estimatedCalories: state.estimatedCalories,
            leveledUp: state.leveledUp,
            newLevel: state.newLevel,
            onContinue: () {
              context.read<WorkoutSessionBloc>().add(
                const WorkoutSessionReset(),
              );
              context.go('/train');
            },
          ),
          WorkoutStatus.error => Scaffold(
            appBar: AppBar(title: Text(l10n.workout)),
            body: Center(child: Text(state.errorMessage ?? '')),
          ),
        };
      },
    );
  }
}

class _IdleView extends StatelessWidget {
  const _IdleView({required this.l10n});

  final dynamic l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.workout as String)),
      body: Center(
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
                l10n.startWorkout as String,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.noPlanYet as String,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.darkOnSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActiveWorkoutView extends StatelessWidget {
  const _ActiveWorkoutView({required this.state});

  final WorkoutSessionState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.workoutInProgress),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                state.elapsedFormatted,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppColors.primaryGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress bar
          _ProgressHeader(state: state),
          // Rest timer overlay
          if (state.status == WorkoutStatus.resting)
            _RestTimerBanner(
              seconds: state.restSecondsRemaining,
              onSkip: () {
                context.read<WorkoutSessionBloc>().add(
                  const WorkoutRestTimerSkipped(),
                );
              },
            ),
          // Exercise tabs
          _ExerciseTabs(state: state),
          // Current exercise sets
          Expanded(
            child:
                state.currentExercise != null
                    ? _ExerciseSetsList(
                      state: state,
                      exerciseIndex: state.currentExerciseIndex,
                    )
                    : const SizedBox.shrink(),
          ),
        ],
      ),
      bottomNavigationBar:
          state.allComplete
              ? SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: FilledButton.icon(
                    onPressed: () {
                      context.read<WorkoutSessionBloc>().add(
                        const WorkoutSessionFinished(),
                      );
                    },
                    icon: const Icon(Icons.check_circle),
                    label: Text(l10n.finishWorkout),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                  ),
                ),
              )
              : null,
    );
  }
}

class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({required this.state});

  final WorkoutSessionState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress =
        state.totalSets > 0 ? state.completedSets / state.totalSets : 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${state.completedSets} / ${state.totalSets}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppColors.primaryGreen,
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppColors.darkOnSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: AppColors.darkOutline,
              valueColor: const AlwaysStoppedAnimation(AppColors.primaryGreen),
            ),
          ),
        ],
      ),
    );
  }
}

class _RestTimerBanner extends StatelessWidget {
  const _RestTimerBanner({required this.seconds, required this.onSkip});

  final int seconds;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: AppColors.secondaryOrange.withValues(alpha: 0.15),
      child: Row(
        children: [
          const Icon(
            Icons.pause_circle,
            color: AppColors.secondaryOrange,
            size: 32,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.restTimer,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppColors.secondaryOrange,
                  ),
                ),
                Text(
                  '${seconds}s',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.secondaryOrange,
                  ),
                ),
              ],
            ),
          ),
          TextButton(onPressed: onSkip, child: Text(l10n.skipRest)),
        ],
      ),
    );
  }
}

class _ExerciseTabs extends StatelessWidget {
  const _ExerciseTabs({required this.state});

  final WorkoutSessionState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: state.exercises.length,
        itemBuilder: (context, index) {
          final entry = state.exercises[index];
          final isSelected = index == state.currentExerciseIndex;
          final isComplete = entry.allSetsComplete;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              avatar:
                  isComplete ? const Icon(Icons.check_circle, size: 18) : null,
              label: Text(
                localizedExerciseName(l10n, entry.exercise.nameKey),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              selected: isSelected,
              onSelected: (_) {
                context.read<WorkoutSessionBloc>().add(
                  WorkoutExerciseSelected(index: index),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ExerciseSetsList extends StatelessWidget {
  const _ExerciseSetsList({required this.state, required this.exerciseIndex});

  final WorkoutSessionState state;
  final int exerciseIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final entry = state.exercises[exerciseIndex];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Exercise name + muscle group + description
        Text(
          localizedExerciseName(l10n, entry.exercise.nameKey),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(
              iconDataFromName(entry.muscleGroup.iconName),
              size: 16,
              color: AppColors.secondaryOrange,
            ),
            const SizedBox(width: 4),
            Text(
              localizedMuscleGroupName(l10n, entry.muscleGroup.nameKey),
              style: theme.textTheme.labelMedium?.copyWith(
                color: AppColors.secondaryOrange,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 12),
            _DifficultyDots(difficulty: entry.exercise.difficulty),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          localizedExerciseDesc(l10n, entry.exercise.descriptionKey),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.darkOnSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => launchExerciseVideo(entry.exercise.nameKey),
            icon: const Icon(Icons.play_circle_outline, size: 20),
            label: Text(l10n.watchTutorial),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.secondaryOrange,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Sets header
        Row(
          children: [
            const SizedBox(width: 40),
            Expanded(
              child: Text(
                entry.isTimeBased ? l10n.exerciseDuration : 'Reps',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: AppColors.darkOnSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            if (!entry.isTimeBased)
              Expanded(
                child: Text(
                  'Kg',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.darkOnSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            const SizedBox(width: 56),
          ],
        ),
        const SizedBox(height: 8),
        // Set rows
        ...List.generate(entry.setLogs.length, (setIndex) {
          final setLog = entry.setLogs[setIndex];
          final isTimerActiveForThisExercise =
              state.setTimerRunning &&
              state.setTimerExerciseIndex == exerciseIndex;
          return _SetRow(
            setLog: setLog,
            exerciseIndex: exerciseIndex,
            setIndex: setIndex,
            totalSets: entry.plannedSets,
            isTimeBased: entry.isTimeBased,
            setTimerRunning: isTimerActiveForThisExercise,
            setTimerSecondsRemaining: state.setTimerSecondsRemaining,
            activeTimerSetIndex: state.setTimerSetIndex,
          );
        }),
      ],
    );
  }
}

class _SetRow extends StatelessWidget {
  const _SetRow({
    required this.setLog,
    required this.exerciseIndex,
    required this.setIndex,
    required this.totalSets,
    required this.isTimeBased,
    required this.setTimerRunning,
    required this.setTimerSecondsRemaining,
    required this.activeTimerSetIndex,
  });

  final ExerciseSetLog setLog;
  final int exerciseIndex;
  final int setIndex;
  final int totalSets;
  final bool isTimeBased;
  final bool setTimerRunning;
  final int setTimerSecondsRemaining;
  final int activeTimerSetIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isThisSetTimerActive =
        setTimerRunning && activeTimerSetIndex == setIndex;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        color:
            setLog.completed
                ? AppColors.primaryGreen.withValues(alpha: 0.08)
                : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              // Set number
              SizedBox(
                width: 40,
                child: Text(
                  l10n.setComplete(setLog.setNumber, totalSets),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color:
                        setLog.completed
                            ? AppColors.primaryGreen
                            : AppColors.darkOnSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (isTimeBased) ...[
                // Timer display for time-based exercises
                Expanded(
                  child: _TimerDisplay(
                    setLog: setLog,
                    exerciseIndex: exerciseIndex,
                    setIndex: setIndex,
                    isRunning: isThisSetTimerActive,
                    secondsRemaining:
                        isThisSetTimerActive
                            ? setTimerSecondsRemaining
                            : setLog.targetDurationSeconds,
                  ),
                ),
              ] else ...[
                // Reps input
                Expanded(
                  child: _CompactNumberInput(
                    value: setLog.reps,
                    enabled: !setLog.completed,
                    onChanged: (v) {
                      context.read<WorkoutSessionBloc>().add(
                        WorkoutSetRepsChanged(
                          exerciseIndex: exerciseIndex,
                          setIndex: setIndex,
                          reps: v,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                // Weight input
                Expanded(
                  child: _CompactWeightInput(
                    value: setLog.weight,
                    enabled: !setLog.completed,
                    onChanged: (v) {
                      context.read<WorkoutSessionBloc>().add(
                        WorkoutSetWeightChanged(
                          exerciseIndex: exerciseIndex,
                          setIndex: setIndex,
                          weight: v,
                        ),
                      );
                    },
                  ),
                ),
              ],
              const SizedBox(width: 8),
              // Complete button
              SizedBox(
                width: 48,
                child:
                    setLog.completed
                        ? const Icon(
                          Icons.check_circle,
                          color: AppColors.primaryGreen,
                        )
                        : IconButton(
                          onPressed: () {
                            context.read<WorkoutSessionBloc>().add(
                              WorkoutSetCompleted(
                                exerciseIndex: exerciseIndex,
                                setIndex: setIndex,
                              ),
                            );
                          },
                          icon: const Icon(Icons.check_circle_outline),
                          color: AppColors.darkDisabled,
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimerDisplay extends StatelessWidget {
  const _TimerDisplay({
    required this.setLog,
    required this.exerciseIndex,
    required this.setIndex,
    required this.isRunning,
    required this.secondsRemaining,
  });

  final ExerciseSetLog setLog;
  final int exerciseIndex;
  final int setIndex;
  final bool isRunning;
  final int secondsRemaining;

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (setLog.completed) {
      return Center(
        child: Text(
          _formatTime(setLog.targetDurationSeconds),
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryGreen,
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          _formatTime(secondsRemaining),
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: isRunning ? AppColors.secondaryOrange : null,
          ),
        ),
        const SizedBox(width: 8),
        if (!isRunning)
          GestureDetector(
            onTap: () {
              context.read<WorkoutSessionBloc>().add(
                WorkoutSetTimerStarted(
                  exerciseIndex: exerciseIndex,
                  setIndex: setIndex,
                ),
              );
            },
            child: Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryGreen,
              ),
              child: const Icon(
                Icons.play_arrow,
                size: 20,
                color: AppColors.darkBackground,
              ),
            ),
          )
        else
          GestureDetector(
            onTap: () {
              context.read<WorkoutSessionBloc>().add(
                const WorkoutSetTimerStopped(),
              );
            },
            child: Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.secondaryOrange,
              ),
              child: const Icon(
                Icons.stop,
                size: 20,
                color: AppColors.darkBackground,
              ),
            ),
          ),
      ],
    );
  }
}

class _CompactNumberInput extends StatefulWidget {
  const _CompactNumberInput({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  final int value;
  final bool enabled;
  final ValueChanged<int> onChanged;

  @override
  State<_CompactNumberInput> createState() => _CompactNumberInputState();
}

class _CompactNumberInputState extends State<_CompactNumberInput> {
  Timer? _holdTimer;

  void _startHold(int delta) {
    _holdTimer?.cancel();
    _holdTimer = Timer.periodic(const Duration(milliseconds: 80), (_) {
      final next = widget.value + delta;
      if (next >= 1) widget.onChanged(next);
    });
  }

  void _stopHold() {
    _holdTimer?.cancel();
    _holdTimer = null;
  }

  Future<void> _showEditDialog() async {
    final controller = TextEditingController(text: '${widget.value}');
    final result = await showDialog<int>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: Text(ctx.l10n.exerciseReps(0).replaceAll('0', '').trim()),
            content: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              autofocus: true,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              onSubmitted: (v) {
                final parsed = int.tryParse(v);
                Navigator.pop(ctx, parsed);
              },
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(ctx.l10n.cancel),
              ),
              FilledButton(
                onPressed: () {
                  final parsed = int.tryParse(controller.text);
                  Navigator.pop(ctx, parsed);
                },
                child: Text(ctx.l10n.confirm),
              ),
            ],
          ),
    );
    controller.dispose();
    if (result != null && result >= 1) {
      widget.onChanged(result);
    }
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _RoundButton(
          icon: Icons.remove,
          onTap:
              widget.enabled && widget.value > 1
                  ? () => widget.onChanged(widget.value - 1)
                  : null,
          onLongPressStart:
              widget.enabled && widget.value > 1 ? () => _startHold(-1) : null,
          onLongPressEnd: _stopHold,
        ),
        GestureDetector(
          onTap: widget.enabled ? _showEditDialog : null,
          child: SizedBox(
            width: 32,
            child: Text(
              '${widget.value}',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        _RoundButton(
          icon: Icons.add,
          onTap:
              widget.enabled ? () => widget.onChanged(widget.value + 1) : null,
          onLongPressStart: widget.enabled ? () => _startHold(1) : null,
          onLongPressEnd: _stopHold,
        ),
      ],
    );
  }
}

class _CompactWeightInput extends StatefulWidget {
  const _CompactWeightInput({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  final double value;
  final bool enabled;
  final ValueChanged<double> onChanged;

  @override
  State<_CompactWeightInput> createState() => _CompactWeightInputState();
}

class _CompactWeightInputState extends State<_CompactWeightInput> {
  Timer? _holdTimer;

  void _startHold(double delta) {
    _holdTimer?.cancel();
    _holdTimer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      final next = (widget.value + delta).clamp(0.0, 999.0);
      widget.onChanged(next);
    });
  }

  void _stopHold() {
    _holdTimer?.cancel();
    _holdTimer = null;
  }

  Future<void> _showEditDialog() async {
    final display =
        widget.value % 1 == 0
            ? '${widget.value.toInt()}'
            : widget.value.toStringAsFixed(1);
    final controller = TextEditingController(text: display);
    final result = await showDialog<double>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('Kg'),
            content: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              autofocus: true,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              onSubmitted: (v) {
                final parsed = double.tryParse(v);
                Navigator.pop(ctx, parsed);
              },
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(ctx.l10n.cancel),
              ),
              FilledButton(
                onPressed: () {
                  final parsed = double.tryParse(controller.text);
                  Navigator.pop(ctx, parsed);
                },
                child: Text(ctx.l10n.confirm),
              ),
            ],
          ),
    );
    controller.dispose();
    if (result != null && result >= 0) {
      widget.onChanged(result);
    }
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _RoundButton(
          icon: Icons.remove,
          onTap:
              widget.enabled && widget.value > 0
                  ? () => widget.onChanged((widget.value - 2.5).clamp(0, 999))
                  : null,
          onLongPressStart:
              widget.enabled && widget.value > 0
                  ? () => _startHold(-2.5)
                  : null,
          onLongPressEnd: _stopHold,
        ),
        GestureDetector(
          onTap: widget.enabled ? _showEditDialog : null,
          child: SizedBox(
            width: 40,
            child: Text(
              widget.value % 1 == 0
                  ? '${widget.value.toInt()}'
                  : widget.value.toStringAsFixed(1),
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        _RoundButton(
          icon: Icons.add,
          onTap:
              widget.enabled
                  ? () => widget.onChanged(widget.value + 2.5)
                  : null,
          onLongPressStart: widget.enabled ? () => _startHold(2.5) : null,
          onLongPressEnd: _stopHold,
        ),
      ],
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.onTap,
    this.onLongPressStart,
    this.onLongPressEnd,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final VoidCallback? onLongPressStart;
  final VoidCallback? onLongPressEnd;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPressStart:
          onLongPressStart != null ? (_) => onLongPressStart!() : null,
      onLongPressEnd: onLongPressEnd != null ? (_) => onLongPressEnd!() : null,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: onTap != null ? AppColors.darkSurfaceHigh : Colors.transparent,
        ),
        child: Icon(
          icon,
          size: 16,
          color:
              onTap != null ? AppColors.darkOnSurface : AppColors.darkDisabled,
        ),
      ),
    );
  }
}

class _DifficultyDots extends StatelessWidget {
  const _DifficultyDots({required this.difficulty});

  final int difficulty;

  @override
  Widget build(BuildContext context) {
    final color = switch (difficulty) {
      1 => AppColors.primaryGreen,
      2 => AppColors.secondaryOrange,
      _ => AppColors.error,
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: Icon(
            i < difficulty ? Icons.circle : Icons.circle_outlined,
            size: 8,
            color: i < difficulty ? color : AppColors.darkDisabled,
          ),
        );
      }),
    );
  }
}
