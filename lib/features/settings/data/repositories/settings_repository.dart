import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:orkela_fit/core/database/app_database.dart';
import 'package:orkela_fit/core/notifications/notification_service.dart';

class SettingsRepository {
  const SettingsRepository({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  Stream<NotificationSetting?> watchNotificationSettings() =>
      _db.notificationSettingsDao.watchSettings();

  Future<NotificationSetting?> getNotificationSettings() =>
      _db.notificationSettingsDao.getSettings();

  Future<void> ensureNotificationSettings(int userId) async {
    final existing = await _db.notificationSettingsDao.getSettings();
    if (existing == null) {
      await _db.notificationSettingsDao.insertSettings(
        NotificationSettingsCompanion(userId: Value(userId)),
      );
    }
  }

  Future<void> toggleNotifications({
    required bool enabled,
    required String title,
    required String body,
  }) async {
    final settings = await _db.notificationSettingsDao.getSettings();
    if (settings == null) return;

    final updated = settings.copyWith(enabled: enabled);
    await _db.notificationSettingsDao.updateSettings(updated);

    if (enabled) {
      await NotificationService.instance.requestPermission();
      await NotificationService.instance.scheduleTrainingReminders(
        settings: updated,
        title: title,
        body: body,
      );
    } else {
      await NotificationService.instance.cancelAll();
    }
  }

  Future<void> updateReminderTime({
    required int hour,
    required int minute,
    required String title,
    required String body,
  }) async {
    final settings = await _db.notificationSettingsDao.getSettings();
    if (settings == null) return;

    final updated = settings.copyWith(hour: hour, minute: minute);
    await _db.notificationSettingsDao.updateSettings(updated);

    if (updated.enabled) {
      await NotificationService.instance.scheduleTrainingReminders(
        settings: updated,
        title: title,
        body: body,
      );
    }
  }

  Future<void> updateTrainingDays({
    required List<int> days,
    required String title,
    required String body,
  }) async {
    final settings = await _db.notificationSettingsDao.getSettings();
    if (settings == null) return;

    final updated = settings.copyWith(daysOfWeek: jsonEncode(days));
    await _db.notificationSettingsDao.updateSettings(updated);

    if (updated.enabled) {
      await NotificationService.instance.scheduleTrainingReminders(
        settings: updated,
        title: title,
        body: body,
      );
    }
  }
}
