// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'muscle_group_dao.dart';

// ignore_for_file: type=lint
mixin _$MuscleGroupDaoMixin on DatabaseAccessor<AppDatabase> {
  $MuscleGroupsTable get muscleGroups => attachedDatabase.muscleGroups;
  MuscleGroupDaoManager get managers => MuscleGroupDaoManager(this);
}

class MuscleGroupDaoManager {
  final _$MuscleGroupDaoMixin _db;
  MuscleGroupDaoManager(this._db);
  $$MuscleGroupsTableTableManager get muscleGroups =>
      $$MuscleGroupsTableTableManager(_db.attachedDatabase, _db.muscleGroups);
}
