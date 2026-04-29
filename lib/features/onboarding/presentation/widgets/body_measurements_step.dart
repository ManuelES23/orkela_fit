import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../bloc/onboarding_bloc.dart';

class BodyMeasurementsStep extends StatelessWidget {
  const BodyMeasurementsStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<OnboardingBloc, OnboardingState>(
      buildWhen:
          (prev, curr) =>
              prev.weight != curr.weight || prev.height != curr.height,
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              _MeasurementCard(
                icon: Icons.monitor_weight,
                title: l10n.profileWeight,
                value: '${state.weight.toStringAsFixed(1)} kg',
                slider: Slider(
                  value: state.weight,
                  min: 30,
                  max: 200,
                  divisions: 340,
                  label: '${state.weight.toStringAsFixed(1)} kg',
                  onChanged: (value) {
                    context.read<OnboardingBloc>().add(
                      OnboardingWeightChanged(weight: value),
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),
              _MeasurementCard(
                icon: Icons.height,
                title: l10n.profileHeight,
                value: '${state.height.toStringAsFixed(0)} cm',
                slider: Slider(
                  value: state.height,
                  min: 100,
                  max: 220,
                  divisions: 120,
                  label: '${state.height.toStringAsFixed(0)} cm',
                  onChanged: (value) {
                    context.read<OnboardingBloc>().add(
                      OnboardingHeightChanged(height: value),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MeasurementCard extends StatelessWidget {
  const _MeasurementCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.slider,
  });

  final IconData icon;
  final String title;
  final String value;
  final Widget slider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  size: 24,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Text(title, style: theme.textTheme.titleMedium),
                const Spacer(),
                Text(
                  value,
                  style: theme.textTheme.displayLarge?.copyWith(
                    fontSize: 28,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            slider,
          ],
        ),
      ),
    );
  }
}
