import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../bloc/settings_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return switch (state.status) {
            SettingsStatus.initial || SettingsStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            SettingsStatus.loaded ||
            SettingsStatus.error => _SettingsContent(state: state),
          };
        },
      ),
    );
  }
}

class _SettingsContent extends StatelessWidget {
  const _SettingsContent({required this.state});

  final SettingsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Notifications section
        Text(
          l10n.settingsNotifications,
          style: theme.textTheme.titleSmall?.copyWith(
            color: AppColors.primaryGreen,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              // Enable toggle
              SwitchListTile(
                title: Text(l10n.settingsNotificationsEnabled),
                secondary: const Icon(Icons.notifications_outlined),
                value: state.notificationsEnabled,
                activeColor: AppColors.primaryGreen,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(
                    SettingsNotificationsToggled(
                      enabled: value,
                      notificationTitle: l10n.notificationTitle,
                      notificationBody: l10n.notificationBody(''),
                    ),
                  );
                },
              ),
              const Divider(height: 1),
              // Reminder time
              ListTile(
                leading: const Icon(Icons.access_time),
                title: Text(l10n.settingsNotificationsTime),
                trailing: Text(
                  state.reminderTimeFormatted,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                enabled: state.notificationsEnabled,
                onTap:
                    state.notificationsEnabled
                        ? () => _showTimePicker(context, state)
                        : null,
              ),
              const Divider(height: 1),
              // Training days
              ListTile(
                leading: const Icon(Icons.calendar_today),
                title: Text(l10n.settingsNotificationsDays),
                enabled: state.notificationsEnabled,
              ),
              if (state.notificationsEnabled)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: _DayChips(state: state),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Appearance section
        Text(
          l10n.settingsTheme,
          style: theme.textTheme.titleSmall?.copyWith(
            color: AppColors.primaryGreen,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.dark_mode),
            title: Text(l10n.settingsTheme),
            trailing: Text(
              l10n.settingsThemeDark,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.darkOnSurfaceVariant,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        // Language section
        Text(
          l10n.settingsLanguage,
          style: theme.textTheme.titleSmall?.copyWith(
            color: AppColors.primaryGreen,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.settingsLanguage),
            trailing: Text(
              Localizations.localeOf(context).languageCode.toUpperCase(),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.darkOnSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _showTimePicker(
    BuildContext context,
    SettingsState state,
  ) async {
    final l10n = context.l10n;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: state.reminderHour,
        minute: state.reminderMinute,
      ),
    );
    if (picked != null && context.mounted) {
      context.read<SettingsBloc>().add(
        SettingsReminderTimeChanged(
          hour: picked.hour,
          minute: picked.minute,
          notificationTitle: l10n.notificationTitle,
          notificationBody: l10n.notificationBody(''),
        ),
      );
    }
  }
}

class _DayChips extends StatelessWidget {
  const _DayChips({required this.state});

  final SettingsState state;

  static const _dayLabels = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Wrap(
      spacing: 8,
      children: List.generate(7, (index) {
        final dayOfWeek = index + 1; // 1=Monday ... 7=Sunday
        final isSelected = state.trainingDays.contains(dayOfWeek);

        return FilterChip(
          label: Text(_dayLabels[index]),
          selected: isSelected,
          onSelected: (selected) {
            final updatedDays = List<int>.from(state.trainingDays);
            if (selected) {
              updatedDays.add(dayOfWeek);
            } else {
              updatedDays.remove(dayOfWeek);
            }
            updatedDays.sort();
            context.read<SettingsBloc>().add(
              SettingsTrainingDaysChanged(
                days: updatedDays,
                notificationTitle: l10n.notificationTitle,
                notificationBody: l10n.notificationBody(''),
              ),
            );
          },
        );
      }),
    );
  }
}
