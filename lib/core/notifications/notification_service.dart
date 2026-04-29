import 'dart:convert';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../database/app_database.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
      macOS: darwinSettings,
    );

    await _plugin.initialize(initSettings);
    _initialized = true;
  }

  Future<bool> requestPermission() async {
    final android =
        _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
    if (android != null) {
      final granted = await android.requestNotificationsPermission();
      return granted ?? false;
    }
    return true;
  }

  Future<void> scheduleTrainingReminders({
    required NotificationSetting settings,
    required String title,
    required String body,
  }) async {
    // Cancel all existing
    await _plugin.cancelAll();

    if (!settings.enabled) return;

    final days = _parseDays(settings.daysOfWeek);

    for (final day in days) {
      final scheduledDate = _nextDateForDay(
        day,
        settings.hour,
        settings.minute,
      );

      await _plugin.zonedSchedule(
        day, // unique id per day
        title,
        body,
        scheduledDate,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'training_reminders',
            'Training Reminders',
            channelDescription: 'Reminders to train on scheduled days',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      );
    }
  }

  Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  /// Schedules a weight reminder notification 15 days from now.
  /// Call this after each weight log to reschedule.
  Future<void> scheduleWeightReminder({
    required String title,
    required String body,
  }) async {
    // Cancel any existing weight reminder (id 100)
    await _plugin.cancel(100);

    final scheduledDate = tz.TZDateTime.now(
      tz.local,
    ).add(const Duration(days: 15));

    await _plugin.zonedSchedule(
      100,
      title,
      body,
      scheduledDate,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'weight_reminders',
          'Weight Reminders',
          channelDescription: 'Reminders to log your weight every 15 days',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  /// Checks if a weight reminder should be shown based on last log date.
  /// Returns true if last log is >= 15 days old or if there are no logs.
  bool shouldRemindWeight(DateTime? lastLogDate) {
    if (lastLogDate == null) return true;
    return DateTime.now().difference(lastLogDate).inDays >= 15;
  }

  List<int> _parseDays(String daysJson) {
    try {
      final decoded = jsonDecode(daysJson);
      if (decoded is List) {
        return decoded.cast<int>();
      }
    } catch (_) {}
    return [1, 2, 3, 4, 5];
  }

  tz.TZDateTime _nextDateForDay(int dayOfWeek, int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    // Advance to the correct day of week
    while (scheduled.weekday != dayOfWeek) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    // If that time already passed this week, move to next week
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 7));
    }

    return scheduled;
  }
}
