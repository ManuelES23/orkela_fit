part of 'history_bloc.dart';

enum HistoryStatus { initial, loading, loaded, error }

final class HistoryState extends Equatable {
  const HistoryState({
    this.status = HistoryStatus.initial,
    this.allSessions = const [],
    this.trainedDates = const {},
    this.restDates = const {},
    this.focusedDate,
    this.selectedDate,
    this.selectedDaySessions = const [],
    this.errorMessage,
  });

  final HistoryStatus status;
  final List<WorkoutSession> allSessions;
  final Set<DateTime> trainedDates;
  final Set<DateTime> restDates;
  final DateTime? focusedDate;
  final DateTime? selectedDate;
  final List<SessionSummary> selectedDaySessions;
  final String? errorMessage;

  HistoryState copyWith({
    HistoryStatus? status,
    List<WorkoutSession>? allSessions,
    Set<DateTime>? trainedDates,
    Set<DateTime>? restDates,
    DateTime? focusedDate,
    DateTime? selectedDate,
    List<SessionSummary>? selectedDaySessions,
    String? errorMessage,
  }) {
    return HistoryState(
      status: status ?? this.status,
      allSessions: allSessions ?? this.allSessions,
      trainedDates: trainedDates ?? this.trainedDates,
      restDates: restDates ?? this.restDates,
      focusedDate: focusedDate ?? this.focusedDate,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedDaySessions: selectedDaySessions ?? this.selectedDaySessions,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    allSessions,
    trainedDates,
    restDates,
    focusedDate,
    selectedDate,
    selectedDaySessions,
    errorMessage,
  ];
}
