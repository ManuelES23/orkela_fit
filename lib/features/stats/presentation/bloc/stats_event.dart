part of 'stats_bloc.dart';

sealed class StatsEvent {
  const StatsEvent();
}

final class StatsStarted extends StatsEvent {
  const StatsStarted();
}

final class StatsRefreshed extends StatsEvent {
  const StatsRefreshed();
}
