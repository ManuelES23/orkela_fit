---
description: "BLoC/Cubit pattern conventions for Orkela Fit. Use when creating or editing BLoC events, states, or bloc classes."
applyTo: "**/bloc/**"
---

# BLoC Pattern Conventions

## File Structure per Feature

```
feature_name/
└── presentation/
    └── bloc/
        ├── feature_name_bloc.dart
        ├── feature_name_event.dart
        └── feature_name_state.dart
```

## Events

- Use `sealed class` for the base event.
- One class per user action or trigger.
- Name: verb in past tense or imperative describing what happened.
- Keep events data-only (no logic).

```dart
sealed class TrainingPlanEvent {
  const TrainingPlanEvent();
}

final class TrainingPlanRequested extends TrainingPlanEvent {
  const TrainingPlanRequested({required this.userId});
  final int userId;
}

final class TrainingPlanGenerated extends TrainingPlanEvent {
  const TrainingPlanGenerated({required this.preferences});
  final UserPreferences preferences;
}
```

## States

- Extend `Equatable` for value comparison.
- Use a single class with status enum pattern (preferred) or sealed classes.
- Standard statuses: `initial`, `loading`, `loaded`, `error`.
- Include all data the UI needs to render.

```dart
enum TrainingPlanStatus { initial, loading, loaded, error }

final class TrainingPlanState extends Equatable {
  const TrainingPlanState({
    this.status = TrainingPlanStatus.initial,
    this.plan,
    this.errorMessage,
  });

  final TrainingPlanStatus status;
  final TrainingPlan? plan;
  final String? errorMessage;

  TrainingPlanState copyWith({
    TrainingPlanStatus? status,
    TrainingPlan? plan,
    String? errorMessage,
  }) {
    return TrainingPlanState(
      status: status ?? this.status,
      plan: plan ?? this.plan,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, plan, errorMessage];
}
```

## Bloc

- Inject the repository via constructor (dependency injection).
- Register event handlers in the constructor body with `on<Event>`.
- Emit states in response to events. Never call `emit` outside event handlers.
- Name: `FeatureNameBloc` (matches the feature).

```dart
class TrainingPlanBloc extends Bloc<TrainingPlanEvent, TrainingPlanState> {
  TrainingPlanBloc({required TrainingPlanRepository repository})
      : _repository = repository,
        super(const TrainingPlanState()) {
    on<TrainingPlanRequested>(_onRequested);
  }

  final TrainingPlanRepository _repository;

  Future<void> _onRequested(
    TrainingPlanRequested event,
    Emitter<TrainingPlanState> emit,
  ) async {
    emit(state.copyWith(status: TrainingPlanStatus.loading));
    try {
      final plan = await _repository.getPlan(event.userId);
      emit(state.copyWith(status: TrainingPlanStatus.loaded, plan: plan));
    } catch (e) {
      emit(state.copyWith(
        status: TrainingPlanStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }
}
```

## Cubit (for simple state)

- Use Cubit when there are no complex events, only method calls.
- Same state conventions as Bloc.

## Rules

- Never use `setState` for business logic.
- Provide BLoCs via `BlocProvider` at the route level in `app_router.dart`.
- Close BLoCs automatically via `BlocProvider` (do not manually close).
- Keep BLoCs thin: delegate business logic to use cases or repositories.
