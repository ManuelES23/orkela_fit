import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/database/app_database.dart';
import '../../data/repositories/stats_repository.dart';
import '../../domain/services/level_service.dart';

part 'stats_event.dart';
part 'stats_state.dart';

class StatsBloc extends Bloc<StatsEvent, StatsState> {
  StatsBloc({
    required StatsRepository repository,
    required LevelService levelService,
  }) : _repository = repository,
       _levelService = levelService,
       super(const StatsState()) {
    on<StatsStarted>(_onStarted);
    on<StatsRefreshed>(_onRefreshed);
  }

  final StatsRepository _repository;
  final LevelService _levelService;

  Future<void> _onStarted(StatsStarted event, Emitter<StatsState> emit) async {
    emit(state.copyWith(status: StatsStatus.loading));
    try {
      final stats = await _repository.getStats();
      final userLevel = await _loadUserLevel();
      emit(
        state.copyWith(
          status: StatsStatus.loaded,
          stats: stats,
          userLevel: userLevel,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: StatsStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onRefreshed(
    StatsRefreshed event,
    Emitter<StatsState> emit,
  ) async {
    try {
      final stats = await _repository.getStats();
      final userLevel = await _loadUserLevel();
      emit(
        state.copyWith(
          status: StatsStatus.loaded,
          stats: stats,
          userLevel: userLevel,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: StatsStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<UserLevel?> _loadUserLevel() async {
    final profile = await _levelService.db.userProfileDao.getProfile();
    if (profile == null) return null;
    return _levelService.getOrCreateLevel(profile.id);
  }
}
