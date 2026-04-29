---
description: "Scaffold a new page/screen with BLoC integration for Orkela Fit"
agent: "agent"
argument-hint: "Feature name and page purpose (e.g. 'workout_session - active workout tracking page')"
---

Create a new page for Orkela Fit following these rules:

## Input Required

- Feature name (snake_case)
- Page name and purpose

## Steps

1. Create the page file at `lib/features/{feature}/presentation/pages/{page_name}_page.dart`.

2. The page must be a `StatelessWidget` with a `const` constructor.

3. Use this structure:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class {PageName}Page extends StatelessWidget {
  const {PageName}Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.{pageTitle}),
      ),
      body: BlocBuilder<{Feature}Bloc, {Feature}State>(
        builder: (context, state) {
          return switch (state.status) {
            {Feature}Status.initial => const SizedBox.shrink(),
            {Feature}Status.loading => const Center(
                child: CircularProgressIndicator(),
              ),
            {Feature}Status.loaded => _{PageContent}(/* pass data */),
            {Feature}Status.error => Center(
                child: Text(state.errorMessage ?? ''),
              ),
          };
        },
      ),
    );
  }
}
```

4. Add a route in `lib/app/router/app_router.dart` using go_router.

5. Add the localization key for the page title in both ARB files:
   - `lib/core/l10n/app_es.arb`
   - `lib/core/l10n/app_en.arb`

## Rules

- Use `const` constructors everywhere possible.
- Use trailing commas.
- Never hardcode user-facing strings.
- Never use emojis. Use `Icon(Icons.xxx)` for all iconography.
- Follow the Dark Fitness design system for colors and spacing.
