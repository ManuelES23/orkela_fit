---
description: "Dart/Flutter code style conventions for Orkela Fit. Use when writing or reviewing any Dart code."
applyTo: "**/*.dart"
---

# Dart Style Conventions

## Constructors

- Use `const` constructors on every widget and immutable class.
- Always add `const` before constructor calls when all arguments are compile-time constants.

## Formatting

- Always use **trailing commas** in argument lists, parameter lists, collections, and widget trees.
- One widget per line in nested widget trees for readability.

## Variables

- Prefer `final` over `var` when the value is never reassigned.
- Use `late final` only when lazy initialization is truly needed.

## Imports

- **Relative imports** within the same feature module (`import '../data/models/exercise_model.dart';`).
- **Package imports** between different features (`import 'package:orkela_fit/features/profile/...';`).
- Order: dart SDK, flutter SDK, packages, project imports. Separate groups with a blank line.

## Debugging

- Never use `print()`. Use `dart:developer` `log()` instead:
  ```dart
  import 'dart:developer';
  log('Debug message', name: 'FeatureName');
  ```

## Naming

- `UpperCamelCase`: classes, enums, typedefs, type parameters.
- `lowerCamelCase`: variables, functions, parameters, named constants.
- `snake_case`: file names, directory names.
- Prefix private members with `_`.

## Strings

- Never hardcode user-facing strings. Use localization keys from ARB files.
- Use single quotes for strings: `'hello'` not `"hello"`.

## Enums

- Use `enum` for fixed sets of values. Add a `name` or `label` getter if needed for display.
- Never use string comparisons where enums should be used.

## Null Safety

- Avoid `!` (bang operator) unless the value is guaranteed non-null by logic.
- Prefer `??` (if-null) and `?.` (null-aware) operators.

## Icons and Visuals

- Never use emoji characters in strings, comments, or UI text.
- Use `Icon(Icons.xxx)` from Material Icons for all visual indicators.
