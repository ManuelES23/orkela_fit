import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/utils/icon_mapper.dart';
import '../bloc/onboarding_bloc.dart';

class LocationMusclesStep extends StatelessWidget {
  const LocationMusclesStep({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return BlocBuilder<OnboardingBloc, OnboardingState>(
      buildWhen:
          (prev, curr) =>
              prev.location != curr.location ||
              prev.isFullBody != curr.isFullBody ||
              prev.selectedMuscleGroupIds != curr.selectedMuscleGroupIds,
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text(
                l10n.locationTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _LocationCard(
                      icon: Icons.home,
                      title: l10n.locationHome,
                      description: l10n.locationHomeDesc,
                      isSelected: state.location == TrainingLocation.home,
                      onTap: () {
                        context.read<OnboardingBloc>().add(
                          const OnboardingLocationSelected(
                            location: TrainingLocation.home,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _LocationCard(
                      icon: Icons.sports_gymnastics,
                      title: l10n.locationGym,
                      description: l10n.locationGymDesc,
                      isSelected: state.location == TrainingLocation.gym,
                      onTap: () {
                        context.read<OnboardingBloc>().add(
                          const OnboardingLocationSelected(
                            location: TrainingLocation.gym,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                l10n.muscleGroupTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _FullBodyToggle(isFullBody: state.isFullBody),
              const SizedBox(height: 16),
              if (!state.isFullBody) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                      state.availableMuscleGroups.map((mg) {
                        final isSelected = state.selectedMuscleGroupIds
                            .contains(mg.id);
                        return FilterChip(
                          avatar: Icon(
                            iconDataFromName(mg.iconName),
                            size: 18,
                            color:
                                isSelected
                                    ? AppColors.onPrimary
                                    : AppColors.darkOnSurfaceVariant,
                          ),
                          label: Text(
                            localizedMuscleGroupName(l10n, mg.nameKey),
                          ),
                          selected: isSelected,
                          onSelected: (_) {
                            context.read<OnboardingBloc>().add(
                              OnboardingMuscleGroupToggled(
                                muscleGroupId: mg.id,
                              ),
                            );
                          },
                        );
                      }).toList(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _LocationCard extends StatelessWidget {
  const _LocationCard({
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
        child: Column(
          children: [
            Icon(
              icon,
              size: 48,
              color:
                  isSelected ? AppColors.primaryGreen : AppColors.darkDisabled,
            ),
            const SizedBox(height: 12),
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
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.darkOnSurfaceVariant,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _FullBodyToggle extends StatelessWidget {
  const _FullBodyToggle({required this.isFullBody});

  final bool isFullBody;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Row(
      children: [
        Expanded(
          child: _ToggleOption(
            label: l10n.muscleGroupFullBody,
            isSelected: isFullBody,
            onTap: () {
              context.read<OnboardingBloc>().add(
                const OnboardingFullBodyToggled(isFullBody: true),
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ToggleOption(
            label: l10n.muscleGroupSelectAreas,
            isSelected: !isFullBody,
            onTap: () {
              context.read<OnboardingBloc>().add(
                const OnboardingFullBodyToggled(isFullBody: false),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ToggleOption extends StatelessWidget {
  const _ToggleOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? AppColors.primaryGreen.withValues(alpha: 0.1)
                  : AppColors.darkSurfaceVariant,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.primaryGreen : AppColors.darkOutline,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color:
                isSelected
                    ? AppColors.primaryGreen
                    : AppColors.darkOnSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
