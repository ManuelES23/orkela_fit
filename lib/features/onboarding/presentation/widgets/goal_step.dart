import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../bloc/onboarding_bloc.dart';

class GoalStep extends StatelessWidget {
  const GoalStep({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return BlocBuilder<OnboardingBloc, OnboardingState>(
      buildWhen: (prev, curr) => prev.goal != curr.goal,
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text(
                l10n.goalTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              ...FitnessGoal.values.map((goal) {
                final isSelected = state.goal == goal;
                final (title, description, icon) = switch (goal) {
                  FitnessGoal.loseWeight => (
                    l10n.goalLoseWeight,
                    l10n.goalLoseWeightDesc,
                    Icons.local_fire_department,
                  ),
                  FitnessGoal.gainMuscle => (
                    l10n.goalGainMuscle,
                    l10n.goalGainMuscleDesc,
                    Icons.fitness_center,
                  ),
                  FitnessGoal.maintain => (
                    l10n.goalMaintain,
                    l10n.goalMaintainDesc,
                    Icons.balance,
                  ),
                };

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _GoalCard(
                    icon: icon,
                    title: title,
                    description: description,
                    isSelected: isSelected,
                    onTap: () {
                      context.read<OnboardingBloc>().add(
                        OnboardingGoalSelected(goal: goal),
                      );
                    },
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({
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
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    isSelected
                        ? AppColors.primaryGreen.withValues(alpha: 0.2)
                        : AppColors.darkSurfaceHigh,
              ),
              child: Icon(
                icon,
                size: 24,
                color:
                    isSelected
                        ? AppColors.primaryGreen
                        : AppColors.darkDisabled,
              ),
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
