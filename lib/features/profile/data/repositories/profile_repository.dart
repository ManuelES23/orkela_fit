import 'dart:io';

import 'package:drift/drift.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:orkela_fit/core/database/app_database.dart';

class ProfileRepository {
  const ProfileRepository({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  Stream<UserProfile?> watchProfile() => _db.userProfileDao.watchProfile();

  Future<UserProfile?> getProfile() => _db.userProfileDao.getProfile();

  Future<bool> updateProfile(UserProfile profile) =>
      _db.userProfileDao.updateProfile(profile);

  Future<List<MuscleGroup>> getSelectedMuscleGroups(int userId) async {
    final selections =
        await (_db.select(_db.userMuscleGroupSelections)
          ..where((s) => s.userId.equals(userId))).get();
    final ids = selections.map((s) => s.muscleGroupId).toList();
    if (ids.isEmpty) return [];
    return (_db.select(_db.muscleGroups)..where((mg) => mg.id.isIn(ids))).get();
  }

  Future<String?> pickAndSavePhoto(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: source,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 80,
    );
    if (picked == null) return null;

    final appDir = await getApplicationDocumentsDirectory();
    final fileName =
        'profile_photo_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final savedPath = p.join(appDir.path, fileName);
    await File(picked.path).copy(savedPath);
    return savedPath;
  }

  Future<void> updateProfilePhoto(int userId, String photoPath) async {
    await (_db.update(_db.userProfiles)..where(
      (u) => u.id.equals(userId),
    )).write(UserProfilesCompanion(profilePhotoPath: Value(photoPath)));
  }
}
