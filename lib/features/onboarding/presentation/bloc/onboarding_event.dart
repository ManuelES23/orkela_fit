part of 'onboarding_bloc.dart';

sealed class OnboardingEvent {
  const OnboardingEvent();
}

final class OnboardingStarted extends OnboardingEvent {
  const OnboardingStarted();
}

final class OnboardingPageChanged extends OnboardingEvent {
  const OnboardingPageChanged({required this.page});
  final int page;
}

final class OnboardingNameChanged extends OnboardingEvent {
  const OnboardingNameChanged({required this.name});
  final String name;
}

final class OnboardingAgeChanged extends OnboardingEvent {
  const OnboardingAgeChanged({required this.age});
  final int age;
}

final class OnboardingWeightChanged extends OnboardingEvent {
  const OnboardingWeightChanged({required this.weight});
  final double weight;
}

final class OnboardingHeightChanged extends OnboardingEvent {
  const OnboardingHeightChanged({required this.height});
  final double height;
}

final class OnboardingGenderSelected extends OnboardingEvent {
  const OnboardingGenderSelected({required this.gender});
  final Gender gender;
}

final class OnboardingGoalSelected extends OnboardingEvent {
  const OnboardingGoalSelected({required this.goal});
  final FitnessGoal goal;
}

final class OnboardingLocationSelected extends OnboardingEvent {
  const OnboardingLocationSelected({required this.location});
  final TrainingLocation location;
}

final class OnboardingMuscleGroupToggled extends OnboardingEvent {
  const OnboardingMuscleGroupToggled({required this.muscleGroupId});
  final int muscleGroupId;
}

final class OnboardingFullBodyToggled extends OnboardingEvent {
  const OnboardingFullBodyToggled({required this.isFullBody});
  final bool isFullBody;
}

final class OnboardingLevelSelected extends OnboardingEvent {
  const OnboardingLevelSelected({required this.level});
  final ExperienceLevel level;
}

final class OnboardingDaysPerWeekChanged extends OnboardingEvent {
  const OnboardingDaysPerWeekChanged({required this.days});
  final int days;
}

final class OnboardingExercisesPerDayChanged extends OnboardingEvent {
  const OnboardingExercisesPerDayChanged({required this.count});
  final int count;
}

final class OnboardingSubmitted extends OnboardingEvent {
  const OnboardingSubmitted();
}
