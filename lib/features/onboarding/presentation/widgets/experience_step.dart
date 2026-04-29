import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../bloc/onboarding_bloc.dart';

class ExperienceStep extends StatelessWidget {
  const ExperienceStep({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return BlocBuilder<OnboardingBloc, OnboardingState>(
      buildWhen:
          (prev, curr) =>
              prev.level != curr.level ||
              prev.daysPerWeek != curr.daysPerWeek ||
              prev.exercisesPerDay != curr.exercisesPerDay,
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text(
                l10n.levelTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...ExperienceLevel.values.map((level) {
                final isSelected = state.level == level;
                final (title, description, icon) = switch (level) {
                  ExperienceLevel.beginner => (
                    l10n.levelBeginner,
                    l10n.levelBeginnerDesc,
                    Icons.looks_one,
                  ),
                  ExperienceLevel.intermediate => (
                    l10n.levelIntermediate,
                    l10n.levelIntermediateDesc,
                    Icons.looks_two,
                  ),
                  ExperienceLevel.advanced => (
                    l10n.levelAdvanced,
                    l10n.levelAdvancedDesc,
                    Icons.looks_3,
                  ),
                };

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _LevelCard(
                    icon: icon,
                    title: title,
                    description: description,
                    isSelected: isSelected,
                    onTap: () {
                      context.read<OnboardingBloc>().add(
                        OnboardingLevelSelected(level: level),
                      );
                    },
                  ),
                );
              }),
              const SizedBox(height: 32),
              Text(
                l10n.daysPerWeekTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  l10n.daysPerWeek(state.daysPerWeek),
                  style: theme.textTheme.displayLarge?.copyWith(
                    color: AppColors.primaryGreen,
                  ),
                ),
              ),
              Slider(
                value: state.daysPerWeek.toDouble(),
                min: 1,
                max: 7,
                divisions: 6,
                label: '${state.daysPerWeek}',
                onChanged: (value) {
                  context.read<OnboardingBloc>().add(
                    OnboardingDaysPerWeekChanged(days: value.round()),
                  );
                },
              ),
              const SizedBox(height: 32),
              Text(
                l10n.exercisesPerDayTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  state.exercisesPerDay == 0
                      ? l10n.exercisesPerDayAuto
                      : '${state.exercisesPerDay}',
                  style: theme.textTheme.displayLarge?.copyWith(
                    color: AppColors.primaryGreen,
                  ),
                ),
              ),
              Slider(
                value: state.exercisesPerDay.toDouble(),
                min: 0,
                max: 10,
                divisions: 10,
                label:
                    state.exercisesPerDay == 0
                        ? l10n.exercisesPerDayAuto
                        : '${state.exercisesPerDay}',
                onChanged: (value) {
                  context.read<OnboardingBloc>().add(
                    OnboardingExercisesPerDayChanged(count: value.round()),
                  );
                },
              ),
              if (state.exercisesPerDay == 0)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    l10n.exercisesPerDayAutoDesc,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.darkOnSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _LevelCard extends StatelessWidget {
  const _LevelCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? AppColors.primaryGreen.withValues(alpha: 0.1)
                  : AppColors.darkSurfaceVariant,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primaryGreen : AppColors.darkOutline,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 32,
              color:
                  isSelected ? AppColors.primaryGreen : AppColors.darkDisabled,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color:
                          isSelected
                              ? AppColors.primaryGreen
                              : AppColors.darkOnSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.darkOnSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppColors.primaryGreen),
          ],
        ),
      ),
    );
  }
}
