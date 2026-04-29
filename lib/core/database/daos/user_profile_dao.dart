import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/user_profiles.dart';

part 'user_profile_dao.g.dart';

@DriftAccessor(tables: [UserProfiles])
class UserProfileDao extends DatabaseAccessor<AppDatabase>
    with _$UserProfileDaoMixin {
  UserProfileDao(super.db);

  Future<UserProfile?> getProfile() =>
      (select(userProfiles)..limit(1)).getSingleOrNull();

  Stream<UserProfile?> watchProfile() =>
      (select(userProfiles)..limit(1)).watchSingleOrNull();

  Future<int> insertProfile(UserProfilesCompanion entry) =>
      into(userProfiles).insert(entry);

  Future<bool> updateProfile(UserProfile entry) =>
      update(userProfiles).replace(entry);

  Future<int> deleteProfile(int id) =>
      (delete(userProfiles)..where((t) => t.id.equals(id))).go();
}
