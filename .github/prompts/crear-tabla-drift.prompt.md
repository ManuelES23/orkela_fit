---
description: "Generate a Drift table definition and DAO with CRUD queries for Orkela Fit"
agent: "agent"
argument-hint: "Table name and columns (e.g. 'exercises - id, name, muscleGroupId, difficulty, location')"
---

Create a Drift table and DAO for Orkela Fit.

## Input Required

- Table name (PascalCase plural, e.g. `Exercises`)
- Column definitions with types

## Steps

1. Create the table file at `lib/core/database/tables/{table_name_snake}.dart`:

```dart
import 'package:drift/drift.dart';

class {TableName} extends Table {
  IntColumn get id => integer().autoIncrement()();
  // Add columns based on input, using appropriate types:
  // TextColumn for strings: text().withLength(min: 1, max: 255)()
  // IntColumn for integers/enums: integer()() or intEnum<MyEnum>()()
  // RealColumn for decimals: real()()
  // BoolColumn for flags: boolean().withDefault(const Constant(false))()
  // DateTimeColumn for dates: dateTime().withDefault(currentDateAndTime)()
  // Nullable: .nullable() before the final ()
  // Foreign key: .references(OtherTable, #id)()
}
```

2. Create the DAO file at `lib/core/database/daos/{table_name_snake}_dao.dart`:

```dart
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/{table_name_snake}.dart';

part '{table_name_snake}_dao.g.dart';

@DriftAccessor(tables: [{TableName}])
class {TableName}Dao extends DatabaseAccessor<AppDatabase>
    with _${TableName}DaoMixin {
  {TableName}Dao(super.db);

  // Read all
  Future<List<{SingularName}>> getAll() => select({tableName}).get();

  // Read by ID
  Future<{SingularName}> getById(int id) =>
      (select({tableName})..where((t) => t.id.equals(id))).getSingle();

  // Watch all (reactive stream for BLoC)
  Stream<List<{SingularName}>> watchAll() => select({tableName}).watch();

  // Insert
  Future<int> insertOne({TableName}Companion entry) =>
      into({tableName}).insert(entry);

  // Update
  Future<bool> updateOne({SingularName} entry) =>
      update({tableName}).replace(entry);

  // Delete by ID
  Future<int> deleteById(int id) =>
      (delete({tableName})..where((t) => t.id.equals(id))).go();
}
```

3. Register the table and DAO in `lib/core/database/app_database.dart`:
   - Add table class to `@DriftDatabase(tables: [...])`.
   - Add DAO class to `@DriftDatabase(daos: [...])`.

4. Remind to run: `dart run build_runner build`

## Rules

- Use `intEnum<>()()` for enum columns, define the enum in the domain layer.
- Use `.references(OtherTable, #id)` for foreign keys.
- Use `.withDefault()` for sensible defaults on non-nullable columns.
- Use `.nullable()` only when null is a valid business state.
- Provide a `.watch()` method for lists that the UI observes reactively.
- Never write raw SQL.
