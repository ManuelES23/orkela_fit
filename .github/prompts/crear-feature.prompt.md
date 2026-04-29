---
description: "Generate the full folder and file structure for a new feature module in Orkela Fit"
agent: "agent"
argument-hint: "Feature name and brief purpose (e.g. 'workout_session - track active workout with sets and reps')"
---

Scaffold a complete feature module for Orkela Fit.

## Input Required

- Feature name (snake_case)
- Brief description of the feature's purpose

## Steps

Create the following folder structure under `lib/features/{feature_name}/`:

```
{feature_name}/
├── data/
│   ├── datasources/
│   │   └── {feature_name}_local_datasource.dart
│   ├── models/
│   │   └── (empty — add models as needed)
│   └── repositories/
│       └── {feature_name}_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── (empty — add entities as needed)
│   ├── repositories/
│   │   └── {feature_name}_repository.dart   (abstract class)
│   └── usecases/
│       └── (empty — add use cases as needed)
└── presentation/
    ├── bloc/
    │   ├── {feature_name}_bloc.dart
    │   ├── {feature_name}_event.dart
    │   └── {feature_name}_state.dart
    ├── pages/
    │   └── {feature_name}_page.dart
    └── widgets/
        └── (empty — extract widgets here)
```

### File Contents

1. **Abstract repository** (`domain/repositories/{feature_name}_repository.dart`):

```dart
abstract class {FeatureName}Repository {
  // Define abstract methods based on feature purpose
}
```

2. **Repository implementation** (`data/repositories/{feature_name}_repository_impl.dart`):

```dart
class {FeatureName}RepositoryImpl implements {FeatureName}Repository {
  const {FeatureName}RepositoryImpl({required {FeatureName}LocalDatasource datasource})
      : _datasource = datasource;

  final {FeatureName}LocalDatasource _datasource;

  // Implement abstract methods
}
```

3. **Local datasource** (`data/datasources/{feature_name}_local_datasource.dart`):

```dart
class {FeatureName}LocalDatasource {
  const {FeatureName}LocalDatasource({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  // DAO access and data operations
}
```

4. **BLoC files**: Follow the bloc-pattern instructions (sealed events, Equatable state with status enum, bloc with repository injection).

5. **Page**: Follow the flutter-ui instructions (StatelessWidget, BlocBuilder with status switch, const constructor).

## After Creation

- Add a route for the page in `lib/app/router/app_router.dart`.
- Add localization keys in both `app_es.arb` and `app_en.arb`.
- Register `BlocProvider` in the route or in `app.dart`.

## Rules

- All code in English. User-facing strings in ARB files only.
- Use `const` constructors and trailing commas everywhere.
- Never use emojis. Only `Icon(Icons.xxx)` for iconography.
- Keep the feature self-contained: relative imports within, package imports outside.
