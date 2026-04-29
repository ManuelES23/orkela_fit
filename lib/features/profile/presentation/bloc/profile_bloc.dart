import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orkela_fit/core/database/app_database.dart';

import '../../../stats/domain/services/level_service.dart';
import '../../data/repositories/profile_repository.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required ProfileRepository repository,
    required LevelService levelService,
  }) : _repository = repository,
       _levelService = levelService,
       super(const ProfileState()) {
    on<ProfileStarted>(_onStarted);
    on<ProfileRefreshed>(_onRefreshed);
    on<ProfilePhotoChanged>(_onPhotoChanged);
  }

  final ProfileRepository _repository;
  final LevelService _levelService;

  Future<void> _onStarted(
    ProfileStarted event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: ProfileStatus.loading));
    await emit.forEach<(UserProfile?, UserLevel?)>(
      _repository.watchProfile().asyncMap((profile) async {
        if (profile == null) return (null, null);
        try {
          final level = await _levelService.getOrCreateLevel(profile.id);
          return (profile, level);
        } catch (_) {
          return (profile, null);
        }
      }),
      onData: (data) {
        final (profile, level) = data;
        if (profile == null) {
          return state.copyWith(status: ProfileStatus.empty);
        }
        return state.copyWith(
          status: ProfileStatus.loaded,
          profile: profile,
          userLevel: level,
        );
      },
      onError:
          (error, _) => state.copyWith(
            status: ProfileStatus.error,
            errorMessage: error.toString(),
          ),
    );
  }

  Future<void> _onRefreshed(
    ProfileRefreshed event,
    Emitter<ProfileState> emit,
  ) async {
    final profile = await _repository.getProfile();
    if (profile == null) {
      emit(state.copyWith(status: ProfileStatus.empty));
      return;
    }
    final level = await _levelService.getOrCreateLevel(profile.id);
    emit(
      state.copyWith(
        status: ProfileStatus.loaded,
        profile: profile,
        userLevel: level,
      ),
    );
  }

  Future<void> _onPhotoChanged(
    ProfilePhotoChanged event,
    Emitter<ProfileState> emit,
  ) async {
    final profile = state.profile;
    if (profile == null) return;
    await _repository.updateProfilePhoto(profile.id, event.photoPath);
  }
}
