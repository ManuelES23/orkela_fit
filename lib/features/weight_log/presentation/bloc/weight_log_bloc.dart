import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orkela_fit/core/database/app_database.dart';
import 'package:orkela_fit/core/notifications/notification_service.dart';

import '../../data/repositories/weight_log_repository.dart';

part 'weight_log_event.dart';
part 'weight_log_state.dart';

class WeightLogBloc extends Bloc<WeightLogEvent, WeightLogState> {
  WeightLogBloc({required WeightLogRepository repository})
    : _repository = repository,
      super(const WeightLogState()) {
    on<WeightLogStarted>(_onStarted);
    on<WeightLogAdded>(_onAdded);
    on<WeightLogDeleted>(_onDeleted);
  }

  final WeightLogRepository _repository;

  Future<void> _onStarted(
    WeightLogStarted event,
    Emitter<WeightLogState> emit,
  ) async {
    emit(state.copyWith(status: WeightLogStatus.loading));
    await emit.forEach<List<WeightLog>>(
      _repository.watchLogs(),
      onData:
          (logs) => state.copyWith(status: WeightLogStatus.loaded, logs: logs),
      onError:
          (error, _) => state.copyWith(
            status: WeightLogStatus.error,
            errorMessage: error.toString(),
          ),
    );
  }

  Future<void> _onAdded(
    WeightLogAdded event,
    Emitter<WeightLogState> emit,
  ) async {
    await _repository.addLog(event.weight);
    // Reschedule weight reminder for 15 days from now
    await NotificationService.instance.scheduleWeightReminder(
      title: event.reminderTitle,
      body: event.reminderBody,
    );
  }

  Future<void> _onDeleted(
    WeightLogDeleted event,
    Emitter<WeightLogState> emit,
  ) async {
    await _repository.deleteLog(event.id);
  }
}
