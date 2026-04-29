import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/l10n_extension.dart';
import '../../features/history/presentation/pages/history_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/stats/presentation/pages/stats_page.dart';
import '../../features/training_plan/presentation/pages/training_plan_page.dart';
import '../../features/weight_log/presentation/pages/weight_log_page.dart';
import '../../features/history/presentation/bloc/history_bloc.dart';
import '../../features/stats/presentation/bloc/stats_bloc.dart';
import '../../features/training_plan/presentation/bloc/training_plan_bloc.dart';
import '../../features/workout_session/presentation/bloc/workout_session_bloc.dart';
import '../../features/workout_session/presentation/pages/train_page.dart';
import '../../features/workout_session/presentation/pages/workout_session_page.dart';

GoRouter appRouter({required bool hasProfile}) => GoRouter(
  initialLocation: hasProfile ? '/' : '/onboarding',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return _MainShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              name: 'home',
              builder: (context, state) => const StatsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/plan',
              name: 'plan',
              builder: (context, state) => const TrainingPlanPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/train',
              name: 'train',
              builder: (context, state) => const TrainPage(),
              routes: [
                GoRoute(
                  path: 'session',
                  name: 'workout-session',
                  builder: (context, state) {
                    final dayId = state.extra as int?;
                    if (dayId != null) {
                      context.read<WorkoutSessionBloc>().add(
                        WorkoutSessionStarted(planDayId: dayId),
                      );
                    }
                    return const WorkoutSessionPage();
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/history',
              name: 'history',
              builder: (context, state) => const HistoryPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              name: 'profile',
              builder: (context, state) => const ProfilePage(),
              routes: [
                GoRoute(
                  path: 'settings',
                  name: 'settings',
                  builder: (context, state) => const SettingsPage(),
                ),
                GoRoute(
                  path: 'weight-log',
                  name: 'weight-log',
                  builder: (context, state) => const WeightLogPage(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),
  ],
);

class _MainShell extends StatelessWidget {
  const _MainShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          if (index == 0) {
            context.read<StatsBloc>().add(const StatsRefreshed());
          }
          if (index == 1) {
            context.read<TrainingPlanBloc>().add(const TrainingPlanRefreshed());
          }
          if (index == 2) {
            context.read<TrainingPlanBloc>().add(const TrainingPlanRefreshed());
          }
          if (index == 3) {
            context.read<HistoryBloc>().add(const HistoryStarted());
          }
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: const Icon(Icons.insights),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_today_outlined),
            selectedIcon: const Icon(Icons.calendar_today),
            label: l10n.navPlan,
          ),
          NavigationDestination(
            icon: const Icon(Icons.fitness_center_outlined),
            selectedIcon: const Icon(Icons.fitness_center),
            label: l10n.navTrain,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: const Icon(Icons.bar_chart),
            label: l10n.navHistory,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outlined),
            selectedIcon: const Icon(Icons.person),
            label: l10n.navProfile,
          ),
        ],
      ),
    );
  }
}
