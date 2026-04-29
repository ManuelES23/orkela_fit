# Orkela Fit - Project Guidelines

## Project Overview

Orkela Fit is a Flutter mobile app for personal workout tracking with personalized training plans, routine tracking, notifications, and bilingual support (es/en). Fully local storage (SQLite via Drift), BLoC state management, feature-first architecture.

## Architecture

- **Pattern:** Feature-first with layers per module: `data/` (models, repositories, datasources), `domain/` (entities, usecases), `presentation/` (bloc, pages, widgets)
- **State management:** BLoC / Cubit only. Never use `setState` for business logic.
- **Database:** Drift (type-safe SQLite). Never write raw SQL.
- **Navigation:** go_router. Declare all routes in `app_router.dart`.
- **i18n:** flutter_localizations + intl with `.arb` files. Never hardcode user-facing strings.

## Code Conventions

- All source code in **English** (variables, classes, functions, comments).
- User-facing text in `.arb` files only (Spanish and English).
- `UpperCamelCase` for classes and enums, `lowerCamelCase` for variables and functions, `snake_case` for file names.
- Use `const` constructors wherever possible.
- Always use trailing commas in function calls, widget trees, and collections.
- Prefer `final` over `var` when the value is not reassigned.
- Imports: relative within the same feature, package imports between features.
- No `print()` statements. Use `dart:developer` `log()` for debugging.

## Visual Rules

- **NEVER use emojis** anywhere: not in code, not in UI strings, not in comments, not in ARB files.
- Use `Icon(Icons.xxx)` from Material Icons for all iconography.
- Theme: "Dark Fitness" with dark backgrounds and neon green / energetic orange accents.

## Project Structure

```
lib/
├── app/                    # App config: MaterialApp, Router, Theme, BlocProviders
│   ├── app.dart
│   ├── theme/
│   └── router/
├── core/                   # Shared infrastructure
│   ├── database/           # Drift DB, tables, DAOs, migrations
│   ├── notifications/      # Local notifications service
│   └── l10n/               # ARB files (es/en)
├── features/               # Feature modules
│   ├── onboarding/
│   ├── profile/
│   ├── training_plan/
│   ├── exercises/
│   ├── workout_session/
│   ├── history/
│   ├── stats/
│   └── settings/
└── main.dart
```

## Dependencies

- flutter_bloc, equatable (state management)
- drift, sqlite3_flutter_libs, path_provider, path (database)
- go_router (navigation)
- flutter_local_notifications, timezone (notifications)
- intl, flutter_localizations (i18n)
- table_calendar (calendar widget)
- fl_chart (progress charts)
- google_fonts (typography)
- flutter_animate (animations)

## Testing

- Run `flutter analyze` before committing. Zero warnings allowed.
- Run `dart run build_runner build` after modifying Drift tables.
