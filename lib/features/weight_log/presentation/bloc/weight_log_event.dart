part of 'weight_log_bloc.dart';

sealed class WeightLogEvent extends Equatable {
  const WeightLogEvent();

  @override
  List<Object?> get props => [];
}

final class WeightLogStarted extends WeightLogEvent {
  const WeightLogStarted();
}

final class WeightLogAdded extends WeightLogEvent {
  const WeightLogAdded({
    required this.weight,
    required this.reminderTitle,
    required this.reminderBody,
  });

  final double weight;
  final String reminderTitle;
  final String reminderBody;

  @override
  List<Object?> get props => [weight, reminderTitle, reminderBody];
}

final class WeightLogDeleted extends WeightLogEvent {
  const WeightLogDeleted({required this.id});

  final int id;

  @override
  List<Object?> get props => [id];
}
