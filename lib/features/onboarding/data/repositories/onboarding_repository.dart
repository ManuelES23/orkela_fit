import 'package:drift/drift.dart';
import 'package:orkela_fit/core/database/app_database.dart';
import 'package:orkela_fit/core/database/enums.dart';

class OnboardingRepository {
  const OnboardingRepository({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  Future<UserProfile?> getExistingProfile() => _db.userProfileDao.getProfile();

  Future<List<MuscleGroup>> getMuscleGroups() => _db.muscleGroupDao.getAll();

  Future<int> saveProfile({
    required String name,
    required int age,
    required double weight,
    required double height,
    required Gender gender,
    required FitnessGoal goal,
    required TrainingLocation location,
    required ExperienceLevel level,
    required int daysPerWeek,
    required int exercisesPerDay,
    required List<int> selectedMuscleGroupIds,
  }) async {
    // Remove any existing profile to prevent duplicates
    final existing = await _db.userProfileDao.getProfile();
    if (existing != null) {
      await _db.userProfileDao.deleteProfile(existing.id);
    }

    final profileId = await _db.userProfileDao.insertProfile(
      UserProfilesCompanion(
        name: Value(name),
        age: Value(age),
        weight: Value(weight),
        height: Value(height),
        gender: Value(gender),
        goal: Value(goal),
        trainingLocation: Value(location),
        experienceLevel: Value(level),
        daysPerWeek: Value(daysPerWeek),
        exercisesPerDay: Value(exercisesPerDay),
      ),
    );

    for (final muscleGroupId in selectedMuscleGroupIds) {
      await _db
          .into(_db.userMuscleGroupSelections)
          .insert(
            UserMuscleGroupSelectionsCompanion(
              userId: Value(profileId),
              muscleGroupId: Value(muscleGroupId),
            ),
          );
    }

    return profileId;
  }
}
