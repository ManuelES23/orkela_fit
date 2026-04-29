import 'package:drift/drift.dart';

import '../app_database.dart';
import '../enums.dart';
import '../tables/exercises.dart';

part 'exercise_dao.g.dart';

@DriftAccessor(tables: [Exercises])
class ExerciseDao extends DatabaseAccessor<AppDatabase>
    with _$ExerciseDaoMixin {
  ExerciseDao(super.db);

  Future<List<Exercise>> getAll() => select(exercises).get();

  Stream<List<Exercise>> watchAll() => select(exercises).watch();

  Future<List<Exercise>> getByMuscleGroup(int muscleGroupId) =>
      (select(exercises)
        ..where((e) => e.muscleGroupId.equals(muscleGroupId))).get();

  Future<List<Exercise>> getByLocation(ExerciseLocation loc) =>
      (select(exercises)..where((e) => e.location.equalsValue(loc))).get();

  Future<List<Exercise>> getByMuscleGroupAndLocation(
    int muscleGroupId,
    ExerciseLocation loc,
  ) =>
      (select(exercises)..where(
        (e) =>
            e.muscleGroupId.equals(muscleGroupId) &
            (e.location.equalsValue(loc) |
                e.location.equalsValue(ExerciseLocation.both)),
      )).get();

  Future<List<Exercise>> getByDifficulty(int difficulty) =>
      (select(exercises)..where((e) => e.difficulty.equals(difficulty))).get();

  Future<Exercise> getById(int id) =>
      (select(exercises)..where((e) => e.id.equals(id))).getSingle();

  Future<int> insertOne(ExercisesCompanion entry) =>
      into(exercises).insert(entry);
}
