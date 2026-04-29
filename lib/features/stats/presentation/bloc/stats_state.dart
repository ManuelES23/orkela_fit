part of 'stats_bloc.dart';

enum StatsStatus { initial, loading, loaded, error }

final class StatsState extends Equatable {
  const StatsState({
    this.status = StatsStatus.initial,
    this.stats,
    this.userLevel,
    this.errorMessage,
  });

  final StatsStatus status;
  final WorkoutStats? stats;
  final UserLevel? userLevel;
  final String? errorMessage;

  StatsState copyWith({
    StatsStatus? status,
    WorkoutStats? stats,
    UserLevel? userLevel,
    String? errorMessage,
  }) {
    return StatsState(
      status: status ?? this.status,
      stats: stats ?? this.stats,
      userLevel: userLevel ?? this.userLevel,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, stats, userLevel, errorMessage];
}
