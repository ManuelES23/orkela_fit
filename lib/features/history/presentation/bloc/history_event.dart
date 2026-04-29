part of 'history_bloc.dart';

sealed class HistoryEvent {
  const HistoryEvent();
}

final class HistoryStarted extends HistoryEvent {
  const HistoryStarted();
}

final class HistoryMonthChanged extends HistoryEvent {
  const HistoryMonthChanged({required this.year, required this.month});
  final int year;
  final int month;
}

final class HistoryDaySelected extends HistoryEvent {
  const HistoryDaySelected({required this.date});
  final DateTime date;
}

final class HistoryRestDayToggled extends HistoryEvent {
  const HistoryRestDayToggled({required this.date});
  final DateTime date;
}
