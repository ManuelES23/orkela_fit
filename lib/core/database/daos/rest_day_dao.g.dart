// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_day_dao.dart';

// ignore_for_file: type=lint
mixin _$RestDayDaoMixin on DatabaseAccessor<AppDatabase> {
  $UserProfilesTable get userProfiles => attachedDatabase.userProfiles;
  $RestDaysTable get restDays => attachedDatabase.restDays;
  RestDayDaoManager get managers => RestDayDaoManager(this);
}

class RestDayDaoManager {
  final _$RestDayDaoMixin _db;
  RestDayDaoManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db.attachedDatabase, _db.userProfiles);
  $$RestDaysTableTableManager get restDays =>
      $$RestDaysTableTableManager(_db.attachedDatabase, _db.restDays);
}
