import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/app.dart';
import 'core/database/app_database.dart';
import 'features/onboarding/data/repositories/onboarding_repository.dart';
import 'features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'features/profile/data/repositories/profile_repository.dart';
import 'features/profile/presentation/bloc/profile_bloc.dart';
import 'features/training_plan/data/repositories/training_plan_repository.dart';
import 'features/training_plan/domain/services/plan_generator_service.dart';
import 'features/training_plan/presentation/bloc/training_plan_bloc.dart';
import 'features/history/data/repositories/history_repository.dart';
import 'features/history/presentation/bloc/history_bloc.dart';
import 'features/stats/data/repositories/stats_repository.dart';
import 'features/stats/domain/services/level_service.dart';
import 'features/stats/presentation/bloc/stats_bloc.dart';
import 'features/settings/data/repositories/settings_repository.dart';
import 'features/settings/presentation/bloc/settings_bloc.dart';
import 'features/weight_log/data/repositories/weight_log_repository.dart';
import 'features/weight_log/presentation/bloc/weight_log_bloc.dart';
import 'features/workout_session/data/repositories/workout_session_repository.dart';
import 'features/workout_session/presentation/bloc/workout_session_bloc.dart';

import 'core/notifications/notification_service.dart';

late AppDatabase database;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  database = AppDatabase();

  await NotificationService.instance.initialize();

  var hasProfile = false;
  try {
    final existingProfile = await database.userProfileDao.getProfile();
    hasProfile = existingProfile != null;

    if (existingProfile != null) {
      await SettingsRepository(
        db: database,
      ).ensureNotificationSettings(existingProfile.id);

      // Schedule weight reminder if needed (async, non-blocking)
      _scheduleWeightReminderIfNeeded();
    }
  } catch (e) {
    log('Initialization error: $e', name: 'main');
  }

  final profileRepo = ProfileRepository(db: database);
  final trainingPlanRepo = TrainingPlanRepository(
    db: database,
    generator: PlanGeneratorService(db: database),
  );

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ProfileRepository>.value(value: profileRepo),
        RepositoryProvider<TrainingPlanRepository>.value(
          value: trainingPlanRepo,
        ),
        RepositoryProvider<LevelService>(
          create: (_) => LevelService(db: database),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create:
                (_) => OnboardingBloc(
                  repository: OnboardingRepository(db: database),
                )..add(const OnboardingStarted()),
          ),
          BlocProvider(
            create:
                (_) => ProfileBloc(
                  repository: profileRepo,
                  levelService: LevelService(db: database),
                )..add(const ProfileStarted()),
          ),
          BlocProvider(
            create:
                (_) =>
                    TrainingPlanBloc(repository: trainingPlanRepo)
                      ..add(const TrainingPlanStarted()),
          ),
          BlocProvider(
            create:
                (_) => WorkoutSessionBloc(
                  repository: WorkoutSessionRepository(db: database),
                  levelService: LevelService(db: database),
                ),
          ),
          BlocProvider(
            create:
                (_) =>
                    HistoryBloc(repository: HistoryRepository(db: database))
                      ..add(const HistoryStarted()),
          ),
          BlocProvider(
            create:
                (_) => StatsBloc(
                  repository: StatsRepository(db: database),
                  levelService: LevelService(db: database),
                )..add(const StatsStarted()),
          ),
          BlocProvider(
            create:
                (_) =>
                    SettingsBloc(repository: SettingsRepository(db: database))
                      ..add(const SettingsStarted()),
          ),
          BlocProvider(
            create:
                (_) =>
                    WeightLogBloc(repository: WeightLogRepository(db: database))
                      ..add(const WeightLogStarted()),
          ),
        ],
        child: OrkelaFitApp(hasProfile: hasProfile),
      ),
    ),
  );
}

/// Fire-and-forget: schedules weight reminder without blocking startup.
Future<void> _scheduleWeightReminderIfNeeded() async {
  try {
    final weightRepo = WeightLogRepository(db: database);
    final logs = await weightRepo.getLogs();
    final lastLogDate = logs.isNotEmpty ? logs.first.loggedAt : null;
    if (NotificationService.instance.shouldRemindWeight(lastLogDate)) {
      await NotificationService.instance.requestPermission();
      await NotificationService.instance.scheduleWeightReminder(
        title: 'Registra tu peso',
        body:
            'Han pasado 15 dias desde tu ultimo registro. Actualiza tu progreso!',
      );
    }
  } catch (e) {
    log('Weight reminder error: $e', name: 'main');
  }
}
