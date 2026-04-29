// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_level_dao.dart';

// ignore_for_file: type=lint
mixin _$UserLevelDaoMixin on DatabaseAccessor<AppDatabase> {
  $UserProfilesTable get userProfiles => attachedDatabase.userProfiles;
  $UserLevelsTable get userLevels => attachedDatabase.userLevels;
  UserLevelDaoManager get managers => UserLevelDaoManager(this);
}

class UserLevelDaoManager {
  final _$UserLevelDaoMixin _db;
  UserLevelDaoManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db.attachedDatabase, _db.userProfiles);
  $$UserLevelsTableTableManager get userLevels =>
      $$UserLevelsTableTableManager(_db.attachedDatabase, _db.userLevels);
}
