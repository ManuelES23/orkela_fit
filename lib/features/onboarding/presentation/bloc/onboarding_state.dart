part of 'onboarding_bloc.dart';

enum OnboardingStatus { editing, submitting, success, error }

final class OnboardingState extends Equatable {
  const OnboardingState({
    this.status = OnboardingStatus.editing,
    this.currentPage = 0,
    this.name = '',
    this.age = 25,
    this.weight = 70.0,
    this.height = 170.0,
    this.gender = Gender.male,
    this.goal = FitnessGoal.gainMuscle,
    this.location = TrainingLocation.home,
    this.level = ExperienceLevel.beginner,
    this.daysPerWeek = 3,
    this.exercisesPerDay = 0,
    this.isFullBody = true,
    this.selectedMuscleGroupIds = const [],
    this.availableMuscleGroups = const [],
    this.errorMessage,
  });

  final OnboardingStatus status;
  final int currentPage;
  final String name;
  final int age;
  final double weight;
  final double height;
  final Gender gender;
  final FitnessGoal goal;
  final TrainingLocation location;
  final ExperienceLevel level;
  final int daysPerWeek;
  final int exercisesPerDay;
  final bool isFullBody;
  final List<int> selectedMuscleGroupIds;
  final List<MuscleGroup> availableMuscleGroups;
  final String? errorMessage;

  static const int totalPages = 6;

  bool get canProceed {
    return switch (currentPage) {
      0 => true,
      1 => name.trim().isNotEmpty,
      2 => true,
      3 => true,
      4 => selectedMuscleGroupIds.isNotEmpty,
      5 => true,
      _ => true,
    };
  }

  OnboardingState copyWith({
    OnboardingStatus? status,
    int? currentPage,
    String? name,
    int? age,
    double? weight,
    double? height,
    Gender? gender,
    FitnessGoal? goal,
    TrainingLocation? location,
    ExperienceLevel? level,
    int? daysPerWeek,
    int? exercisesPerDay,
    bool? isFullBody,
    List<int>? selectedMuscleGroupIds,
    List<MuscleGroup>? availableMuscleGroups,
    String? errorMessage,
  }) {
    return OnboardingState(
      status: status ?? this.status,
      currentPage: currentPage ?? this.currentPage,
      name: name ?? this.name,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      gender: gender ?? this.gender,
      goal: goal ?? this.goal,
      location: location ?? this.location,
      level: level ?? this.level,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      exercisesPerDay: exercisesPerDay ?? this.exercisesPerDay,
      isFullBody: isFullBody ?? this.isFullBody,
      selectedMuscleGroupIds:
          selectedMuscleGroupIds ?? this.selectedMuscleGroupIds,
      availableMuscleGroups:
          availableMuscleGroups ?? this.availableMuscleGroups,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    currentPage,
    name,
    age,
    weight,
    height,
    gender,
    goal,
    location,
    level,
    daysPerWeek,
    exercisesPerDay,
    isFullBody,
    selectedMuscleGroupIds,
    availableMuscleGroups,
    errorMessage,
  ];
}
