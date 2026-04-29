part of 'weight_log_bloc.dart';

enum WeightLogStatus { initial, loading, loaded, error }

final class WeightLogState extends Equatable {
  const WeightLogState({
    this.status = WeightLogStatus.initial,
    this.logs = const [],
    this.errorMessage,
  });

  final WeightLogStatus status;
  final List<WeightLog> logs;
  final String? errorMessage;

  double? get latestWeight => logs.isNotEmpty ? logs.first.weight : null;

  double? get previousWeight => logs.length > 1 ? logs[1].weight : null;

  double? get weightChange {
    if (latestWeight == null || previousWeight == null) return null;
    return latestWeight! - previousWeight!;
  }

  WeightLogState copyWith({
    WeightLogStatus? status,
    List<WeightLog>? logs,
    String? errorMessage,
  }) {
    return WeightLogState(
      status: status ?? this.status,
      logs: logs ?? this.logs,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, logs, errorMessage];
}
