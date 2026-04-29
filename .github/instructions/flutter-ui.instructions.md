---
description: "Flutter UI and presentation layer conventions for Orkela Fit. Use when building pages, widgets, navigation, or connecting UI to BLoC."
applyTo: "**/presentation/**"
---

# Flutter UI Conventions

## Page Structure

- Each page is a `StatelessWidget` (or `StatefulWidget` only when absolutely needed for controllers like `TextEditingController`, `ScrollController`).
- Wrap with `BlocProvider` at the router level, not inside the page.
- Use `BlocBuilder` to rebuild UI based on state, `BlocListener` for side effects (navigation, snackbar).

```dart
class TrainingPlanPage extends StatelessWidget {
  const TrainingPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.trainingPlan)),
      body: BlocBuilder<TrainingPlanBloc, TrainingPlanState>(
        builder: (context, state) {
          return switch (state.status) {
            TrainingPlanStatus.initial => const SizedBox.shrink(),
            TrainingPlanStatus.loading => const Center(
                child: CircularProgressIndicator(),
              ),
            TrainingPlanStatus.loaded => _PlanContent(plan: state.plan!),
            TrainingPlanStatus.error => _ErrorView(
                message: state.errorMessage ?? '',
              ),
          };
        },
      ),
    );
  }
}
```

## Widget Extraction

- Extract large widget subtrees into private widgets in the same file (prefix with `_`).
- If a widget is reused across features, place it in `lib/app/widgets/`.
- Keep `build()` methods under ~50 lines. Extract if larger.

## Navigation (go_router)

- All routes declared in `lib/app/router/app_router.dart`.
- Use `context.go('/path')` for replacing the stack, `context.push('/path')` for pushing.
- Pass data via path parameters or `extra`.
- Use `StatefulShellRoute` for bottom navigation with persistent state.

## Localization

- Access strings via `context.l10n.keyName` (extension method on `BuildContext`).
- Never hardcode user-facing text. Every visible string must come from ARB files.

## Theme Access

- Use `Theme.of(context)` to access colors and text styles.
- Reference custom colors via the app's `AppColors` class or theme extensions.
- Never hardcode color values in widgets.

## Icons and Visuals

- Use `Icon(Icons.xxx)` from Material Icons exclusively.
- Never use emoji characters anywhere in the UI.
- Apply icon color from theme: `Icon(Icons.fitness_center, color: Theme.of(context).colorScheme.primary)`.

## Forms and Input

- Use `Form` + `GlobalKey<FormState>` for validation.
- Use `TextFormField` with validators returning localized error messages.
- Dispose controllers in `StatefulWidget.dispose()`.

## Lists

- Use `ListView.builder` or `SliverList.builder` for dynamic lists (never `Column` with `List.map` for long lists).
- Always provide a `key` for items that can reorder.

## Loading and Empty States

- Show `CircularProgressIndicator` centered during loading.
- Show meaningful empty state with icon + message when lists are empty.
- Show error state with retry button on failures.

## Spacing

- Use `SizedBox(height: X)` or `SizedBox(width: X)` for spacing, based on 8px grid: 4, 8, 12, 16, 24, 32, 48.
- Use `EdgeInsets.symmetric` / `EdgeInsets.all` with multiples of 4.
