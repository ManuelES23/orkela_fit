import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/database/app_database.dart';
import '../../data/repositories/history_repository.dart';

part 'history_event.dart';
part 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  HistoryBloc({required HistoryRepository repository})
    : _repository = repository,
      super(const HistoryState()) {
    on<HistoryStarted>(_onStarted);
    on<HistoryMonthChanged>(_onMonthChanged);
    on<HistoryDaySelected>(_onDaySelected);
    on<HistoryRestDayToggled>(_onRestDayToggled);
  }

  final HistoryRepository _repository;

  Future<void> _onStarted(
    HistoryStarted event,
    Emitter<HistoryState> emit,
  ) async {
    emit(state.copyWith(status: HistoryStatus.loading));
    await emit.forEach<List<WorkoutSession>>(
      _repository.watchAllSessions(),
      onData: (sessions) {
        final completedSessions = sessions.where((s) => s.completed).toList();
        // Reload trained dates for the focused month
        final focused = state.focusedDate ?? DateTime.now();
        add(HistoryMonthChanged(year: focused.year, month: focused.month));
        return state.copyWith(
          status: HistoryStatus.loaded,
          allSessions: completedSessions,
        );
      },
      onError:
          (error, _) => state.copyWith(
            status: HistoryStatus.error,
            errorMessage: error.toString(),
          ),
    );
  }

  Future<void> _onMonthChanged(
    HistoryMonthChanged event,
    Emitter<HistoryState> emit,
  ) async {
    try {
      final trainedDates = await _repository.getTrainedDatesInMonth(
        event.year,
        event.month,
      );
      final restDates = await _repository.getRestDatesInMonth(
        event.year,
        event.month,
      );
      emit(
        state.copyWith(
          focusedDate: DateTime(event.year, event.month),
          trainedDates: trainedDates,
          restDates: restDates,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: HistoryStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onDaySelected(
    HistoryDaySelected event,
    Emitter<HistoryState> emit,
  ) async {
    emit(
      state.copyWith(selectedDate: event.date, selectedDaySessions: const []),
    );
    try {
      final summaries = await _repository.getSessionSummariesForDay(event.date);
      emit(state.copyWith(selectedDaySessions: summaries));
    } catch (e) {
      emit(
        state.copyWith(status: HistoryStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onRestDayToggled(
    HistoryRestDayToggled event,
    Emitter<HistoryState> emit,
  ) async {
    try {
      await _repository.toggleRestDay(event.date);
      // Refresh month data
      final focused = state.focusedDate ?? DateTime.now();
      final trainedDates = await _repository.getTrainedDatesInMonth(
        focused.year,
        focused.month,
      );
      final restDates = await _repository.getRestDatesInMonth(
        focused.year,
        focused.month,
      );
      emit(state.copyWith(trainedDates: trainedDates, restDates: restDates));
    } catch (e) {
      emit(
        state.copyWith(status: HistoryStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
