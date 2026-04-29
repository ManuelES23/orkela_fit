import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/database/app_database.dart';
import '../../data/repositories/settings_repository.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({required SettingsRepository repository})
    : _repository = repository,
      super(const SettingsState()) {
    on<SettingsStarted>(_onStarted);
    on<SettingsNotificationsToggled>(_onNotificationsToggled);
    on<SettingsReminderTimeChanged>(_onReminderTimeChanged);
    on<SettingsTrainingDaysChanged>(_onTrainingDaysChanged);
  }

  final SettingsRepository _repository;

  Future<void> _onStarted(
    SettingsStarted event,
    Emitter<SettingsState> emit,
  ) async {
    emit(state.copyWith(status: SettingsStatus.loading));
    await emit.forEach<NotificationSetting?>(
      _repository.watchNotificationSettings(),
      onData: (settings) {
        if (settings == null) {
          return state.copyWith(status: SettingsStatus.loaded);
        }
        List<int> days;
        try {
          days = (jsonDecode(settings.daysOfWeek) as List).cast<int>();
        } catch (_) {
          days = [1, 2, 3, 4, 5];
        }
        return state.copyWith(
          status: SettingsStatus.loaded,
          notificationsEnabled: settings.enabled,
          reminderHour: settings.hour,
          reminderMinute: settings.minute,
          trainingDays: days,
        );
      },
      onError:
          (error, _) => state.copyWith(
            status: SettingsStatus.error,
            errorMessage: error.toString(),
          ),
    );
  }

  Future<void> _onNotificationsToggled(
    SettingsNotificationsToggled event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _repository.toggleNotifications(
        enabled: event.enabled,
        title: event.notificationTitle,
        body: event.notificationBody,
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SettingsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onReminderTimeChanged(
    SettingsReminderTimeChanged event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _repository.updateReminderTime(
        hour: event.hour,
        minute: event.minute,
        title: event.notificationTitle,
        body: event.notificationBody,
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SettingsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onTrainingDaysChanged(
    SettingsTrainingDaysChanged event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _repository.updateTrainingDays(
        days: event.days,
        title: event.notificationTitle,
        body: event.notificationBody,
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SettingsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
