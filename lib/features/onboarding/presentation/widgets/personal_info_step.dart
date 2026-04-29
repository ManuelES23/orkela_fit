import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../bloc/onboarding_bloc.dart';

class PersonalInfoStep extends StatefulWidget {
  const PersonalInfoStep({super.key});

  @override
  State<PersonalInfoStep> createState() => _PersonalInfoStepState();
}

class _PersonalInfoStepState extends State<PersonalInfoStep> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    final currentName = context.read<OnboardingBloc>().state.name;
    _nameController = TextEditingController(text: currentName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return BlocBuilder<OnboardingBloc, OnboardingState>(
      buildWhen:
          (prev, curr) => prev.age != curr.age || prev.gender != curr.gender,
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text(l10n.profileName, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: l10n.profileName,
                  prefixIcon: const Icon(Icons.person),
                ),
                textCapitalization: TextCapitalization.words,
                onChanged: (value) {
                  context.read<OnboardingBloc>().add(
                    OnboardingNameChanged(name: value),
                  );
                },
              ),
              const SizedBox(height: 32),
              Text(
                '${l10n.profileAge}: ${state.age}',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Slider(
                value: state.age.toDouble(),
                min: 14,
                max: 80,
                divisions: 66,
                label: '${state.age}',
                onChanged: (value) {
                  context.read<OnboardingBloc>().add(
                    OnboardingAgeChanged(age: value.round()),
                  );
                },
              ),
              const SizedBox(height: 32),
              Text(l10n.profileGender, style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
              Row(
                children:
                    Gender.values.map((gender) {
                      final isSelected = state.gender == gender;
                      final label = switch (gender) {
                        Gender.male => l10n.profileGenderMale,
                        Gender.female => l10n.profileGenderFemale,
                        Gender.other => l10n.profileGenderOther,
                      };
                      final icon = switch (gender) {
                        Gender.male => Icons.male,
                        Gender.female => Icons.female,
                        Gender.other => Icons.transgender,
                      };

                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: _SelectionCard(
                            icon: icon,
                            label: label,
                            isSelected: isSelected,
                            onTap: () {
                              context.read<OnboardingBloc>().add(
                                OnboardingGenderSelected(gender: gender),
                              );
                            },
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SelectionCard extends StatelessWidget {
  const _SelectionCard({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16),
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 32,
              color:
                  isSelected ? AppColors.primaryGreen : AppColors.darkDisabled,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                color:
                    isSelected
                        ? AppColors.primaryGreen
                        : AppColors.darkOnSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
