import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/notifications/notification_service.dart';
import '../../../profile/presentation/bloc/profile_bloc.dart';
import '../../../stats/presentation/bloc/stats_bloc.dart';
import '../bloc/onboarding_bloc.dart';
import '../widgets/body_measurements_step.dart';
import '../widgets/experience_step.dart';
import '../widgets/goal_step.dart';
import '../widgets/location_muscles_step.dart';
import '../widgets/personal_info_step.dart';
import '../widgets/welcome_step.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<OnboardingBloc, OnboardingState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (state.status == OnboardingStatus.success) {
          NotificationService.instance.requestPermission();
          context.read<ProfileBloc>().add(const ProfileRefreshed());
          context.read<StatsBloc>().add(const StatsRefreshed());
          context.go('/');
        } else if (state.status == OnboardingStatus.error) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage ?? '')));
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                _StepIndicator(
                  currentPage: state.currentPage,
                  totalPages: OnboardingState.totalPages,
                ),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    onPageChanged: (page) {
                      context.read<OnboardingBloc>().add(
                        OnboardingPageChanged(page: page),
                      );
                    },
                    children: const [
                      WelcomeStep(),
                      PersonalInfoStep(),
                      BodyMeasurementsStep(),
                      GoalStep(),
                      LocationMusclesStep(),
                      ExperienceStep(),
                    ],
                  ),
                ),
                _NavigationButtons(
                  currentPage: state.currentPage,
                  canProceed: state.canProceed,
                  isSubmitting: state.status == OnboardingStatus.submitting,
                  onBack: () => _goToPage(state.currentPage - 1),
                  onNext: () => _goToPage(state.currentPage + 1),
                  onFinish: () {
                    context.read<OnboardingBloc>().add(
                      const OnboardingSubmitted(),
                    );
                  },
                  l10n: l10n,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.currentPage, required this.totalPages});

  final int currentPage;
  final int totalPages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: List.generate(totalPages, (index) {
          final isActive = index <= currentPage;
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color:
                    isActive ? AppColors.primaryGreen : AppColors.darkOutline,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NavigationButtons extends StatelessWidget {
  const _NavigationButtons({
    required this.currentPage,
    required this.canProceed,
    required this.isSubmitting,
    required this.onBack,
    required this.onNext,
    required this.onFinish,
    required this.l10n,
  });

  final int currentPage;
  final bool canProceed;
  final bool isSubmitting;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onFinish;
  final dynamic l10n;

  bool get _isFirstPage => currentPage == 0;
  bool get _isLastPage => currentPage == OnboardingState.totalPages - 1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          if (!_isFirstPage)
            TextButton.icon(
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back),
              label: Text(l10n.onboardingBack as String),
            ),
          const Spacer(),
          if (_isLastPage)
            FilledButton.icon(
              onPressed: canProceed && !isSubmitting ? onFinish : null,
              icon:
                  isSubmitting
                      ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.onPrimary,
                        ),
                      )
                      : const Icon(Icons.check),
              label: Text(l10n.onboardingFinish as String),
            )
          else if (_isFirstPage)
            FilledButton.icon(
              onPressed: onNext,
              icon: const Icon(Icons.arrow_forward),
              label: Text(l10n.onboardingStart as String),
            )
          else
            FilledButton.icon(
              onPressed: canProceed ? onNext : null,
              icon: const Icon(Icons.arrow_forward),
              label: Text(l10n.onboardingNext as String),
            ),
        ],
      ),
    );
  }
}
