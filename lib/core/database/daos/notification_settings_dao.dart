import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/notification_settings.dart';

part 'notification_settings_dao.g.dart';

@DriftAccessor(tables: [NotificationSettings])
class NotificationSettingsDao extends DatabaseAccessor<AppDatabase>
    with _$NotificationSettingsDaoMixin {
  NotificationSettingsDao(super.db);

  Future<NotificationSetting?> getSettings() =>
      select(notificationSettings).getSingleOrNull();

  Stream<NotificationSetting?> watchSettings() =>
      select(notificationSettings).watchSingleOrNull();

  Future<int> insertSettings(NotificationSettingsCompanion entry) =>
      into(notificationSettings).insert(entry);

  Future<bool> updateSettings(NotificationSetting entry) =>
      update(notificationSettings).replace(entry);
}
