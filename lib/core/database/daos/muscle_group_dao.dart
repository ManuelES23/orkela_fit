import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/muscle_groups.dart';

part 'muscle_group_dao.g.dart';

@DriftAccessor(tables: [MuscleGroups])
class MuscleGroupDao extends DatabaseAccessor<AppDatabase>
    with _$MuscleGroupDaoMixin {
  MuscleGroupDao(super.db);

  Future<List<MuscleGroup>> getAll() => select(muscleGroups).get();

  Stream<List<MuscleGroup>> watchAll() => select(muscleGroups).watch();

  Future<MuscleGroup> getById(int id) =>
      (select(muscleGroups)..where((t) => t.id.equals(id))).getSingle();

  Future<int> insertOne(MuscleGroupsCompanion entry) =>
      into(muscleGroups).insert(entry);
}
