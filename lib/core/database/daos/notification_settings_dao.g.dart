// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_settings_dao.dart';

// ignore_for_file: type=lint
mixin _$NotificationSettingsDaoMixin on DatabaseAccessor<AppDatabase> {
  $NotificationSettingsTable get notificationSettings =>
      attachedDatabase.notificationSettings;
  NotificationSettingsDaoManager get managers =>
      NotificationSettingsDaoManager(this);
}

class NotificationSettingsDaoManager {
  final _$NotificationSettingsDaoMixin _db;
  NotificationSettingsDaoManager(this._db);
  $$NotificationSettingsTableTableManager get notificationSettings =>
      $$NotificationSettingsTableTableManager(
        _db.attachedDatabase,
        _db.notificationSettings,
      );
}
