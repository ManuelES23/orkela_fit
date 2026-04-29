part of 'settings_bloc.dart';

enum SettingsStatus { initial, loading, loaded, error }

final class SettingsState extends Equatable {
  const SettingsState({
    this.status = SettingsStatus.initial,
    this.notificationsEnabled = true,
    this.reminderHour = 8,
    this.reminderMinute = 0,
    this.trainingDays = const [1, 2, 3, 4, 5],
    this.errorMessage,
  });

  final SettingsStatus status;
  final bool notificationsEnabled;
  final int reminderHour;
  final int reminderMinute;
  final List<int> trainingDays;
  final String? errorMessage;

  String get reminderTimeFormatted {
    final h = reminderHour.toString().padLeft(2, '0');
    final m = reminderMinute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  SettingsState copyWith({
    SettingsStatus? status,
    bool? notificationsEnabled,
    int? reminderHour,
    int? reminderMinute,
    List<int>? trainingDays,
    String? errorMessage,
  }) {
    return SettingsState(
      status: status ?? this.status,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      trainingDays: trainingDays ?? this.trainingDays,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    notificationsEnabled,
    reminderHour,
    reminderMinute,
    trainingDays,
    errorMessage,
  ];
}
