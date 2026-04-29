---
description: "Generate BLoC event, state, and bloc files for a feature in Orkela Fit"
agent: "agent"
argument-hint: "Feature name and main actions (e.g. 'training_plan - generate, load, update plan')"
---

Create a complete BLoC for an Orkela Fit feature.

## Input Required

- Feature name (snake_case)
- List of main events/actions

## Steps

1. Create three files inside `lib/features/{feature}/presentation/bloc/`:

### {feature_name}\_event.dart

```dart
part of '{feature_name}_bloc.dart';

sealed class {FeatureName}Event {
  const {FeatureName}Event();
}

// One final class per action:
final class {FeatureName}{Action} extends {FeatureName}Event {
  const {FeatureName}{Action}({/* required params */});
  // final fields for any data
}
```

### {feature_name}\_state.dart

```dart
part of '{feature_name}_bloc.dart';

enum {FeatureName}Status { initial, loading, loaded, error }

final class {FeatureName}State extends Equatable {
  const {FeatureName}State({
    this.status = {FeatureName}Status.initial,
    // add data fields as nullable
    this.errorMessage,
  });

  final {FeatureName}Status status;
  final String? errorMessage;
  // data fields

  {FeatureName}State copyWith({
    {FeatureName}Status? status,
    String? errorMessage,
    // data fields
  }) {
    return {FeatureName}State(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
```

### {feature_name}\_bloc.dart

```dart
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part '{feature_name}_event.dart';
part '{feature_name}_state.dart';

class {FeatureName}Bloc extends Bloc<{FeatureName}Event, {FeatureName}State> {
  {FeatureName}Bloc({required {Repository} repository})
      : _repository = repository,
        super(const {FeatureName}State()) {
    on<{FeatureName}{Action}>(_on{Action});
  }

  final {Repository} _repository;

  Future<void> _on{Action}(
    {FeatureName}{Action} event,
    Emitter<{FeatureName}State> emit,
  ) async {
    emit(state.copyWith(status: {FeatureName}Status.loading));
    try {
      // call repository
      emit(state.copyWith(status: {FeatureName}Status.loaded));
    } catch (e) {
      emit(state.copyWith(
        status: {FeatureName}Status.error,
        errorMessage: e.toString(),
      ));
    }
  }
}
```

## Rules

- Inject repository via constructor, store as `final _repository`.
- Use `Equatable` for state. List all fields in `props`.
- Provide `copyWith` on state for immutable updates.
- Events are `sealed` base class with `final` subclasses.
- Use `part`/`part of` to keep the three files connected.
- Never use `print()`. Use `dart:developer` `log()` if debug output is needed.
