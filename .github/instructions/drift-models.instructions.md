---
description: "Drift database conventions for Orkela Fit. Use when creating or editing database tables, DAOs, migrations, or seed data."
applyTo: "**/database/**"
---

# Drift Database Conventions

## Table Definitions

- Define tables as classes extending `Table` in `core/database/tables/`.
- One file per table. File name matches table: `user_profiles.dart` for `UserProfiles`.
- Use Drift column builders, never raw SQL strings.

```dart
class UserProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  RealColumn get weight => real().nullable()();
  IntColumn get goal => intEnum<FitnessGoal>()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
```

## Column Types

| Dart Type   | Drift Builder | Use For             |
| ----------- | ------------- | ------------------- |
| `int`       | `integer()`   | IDs, counts, enums  |
| `String`    | `text()`      | Names, descriptions |
| `double`    | `real()`      | Weight, height      |
| `bool`      | `boolean()`   | Flags               |
| `DateTime`  | `dateTime()`  | Timestamps          |
| `Uint8List` | `blob()`      | Binary data         |

## Enums

- Store enums as integers with `intEnum<MyEnum>()()`.
- Define the enum in the domain layer, reference it in the table.

## DAOs

- One DAO per table or closely related group of tables.
- Place in `core/database/daos/`.
- Extend `DatabaseAccessor` and annotate with `@DriftAccessor(tables: [...])`.
- Return domain entities or Drift-generated data classes.

```dart
@DriftAccessor(tables: [Exercises, MuscleGroups])
class ExerciseDao extends DatabaseAccessor<AppDatabase>
    with _$ExerciseDaoMixin {
  ExerciseDao(super.db);

  Future<List<Exercise>> getAllExercises() => select(exercises).get();

  Future<List<Exercise>> getByMuscleGroup(int muscleGroupId) {
    return (select(exercises)
          ..where((e) => e.muscleGroupId.equals(muscleGroupId)))
        .get();
  }

  Future<int> insertExercise(ExercisesCompanion entry) {
    return into(exercises).insert(entry);
  }
}
```

## Database Class

- Single `AppDatabase` class in `core/database/app_database.dart`.
- List all tables and DAOs.
- Increment `schemaVersion` for every migration.

```dart
@DriftDatabase(tables: [UserProfiles, Exercises, ...], daos: [ExerciseDao, ...])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedData();
        },
      );
}
```

## Seed Data

- Insert initial data (exercises, muscle groups) in `_seedData()` called from `MigrationStrategy.onCreate`.
- Use `batch` for bulk inserts for performance.

## Code Generation

- Run `dart run build_runner build` after any table change.
- Generated files: `*.g.dart` — never edit manually.
- Add `*.g.dart` to version control (or regenerate in CI).

## Rules

- Never write raw SQL queries. Use Drift's type-safe query API.
- Always use `Companion` classes for inserts/updates.
- Use `.watch()` for reactive streams that integrate with BLoC.
- Foreign keys: use `references(OtherTable, #id)` on the column definition.
