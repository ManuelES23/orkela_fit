// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weight_log_dao.dart';

// ignore_for_file: type=lint
mixin _$WeightLogDaoMixin on DatabaseAccessor<AppDatabase> {
  $UserProfilesTable get userProfiles => attachedDatabase.userProfiles;
  $WeightLogsTable get weightLogs => attachedDatabase.weightLogs;
  WeightLogDaoManager get managers => WeightLogDaoManager(this);
}

class WeightLogDaoManager {
  final _$WeightLogDaoMixin _db;
  WeightLogDaoManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db.attachedDatabase, _db.userProfiles);
  $$WeightLogsTableTableManager get weightLogs =>
      $$WeightLogsTableTableManager(_db.attachedDatabase, _db.weightLogs);
}
