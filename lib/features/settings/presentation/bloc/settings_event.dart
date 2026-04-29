part of 'settings_bloc.dart';

sealed class SettingsEvent {
  const SettingsEvent();
}

final class SettingsStarted extends SettingsEvent {
  const SettingsStarted();
}

final class SettingsNotificationsToggled extends SettingsEvent {
  const SettingsNotificationsToggled({
    required this.enabled,
    required this.notificationTitle,
    required this.notificationBody,
  });
  final bool enabled;
  final String notificationTitle;
  final String notificationBody;
}

final class SettingsReminderTimeChanged extends SettingsEvent {
  const SettingsReminderTimeChanged({
    required this.hour,
    required this.minute,
    required this.notificationTitle,
    required this.notificationBody,
  });
  final int hour;
  final int minute;
  final String notificationTitle;
  final String notificationBody;
}

final class SettingsTrainingDaysChanged extends SettingsEvent {
  const SettingsTrainingDaysChanged({
    required this.days,
    required this.notificationTitle,
    required this.notificationBody,
  });
  final List<int> days;
  final String notificationTitle;
  final String notificationBody;
}
