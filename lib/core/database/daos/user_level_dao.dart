import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/user_levels.dart';

part 'user_level_dao.g.dart';

@DriftAccessor(tables: [UserLevels])
class UserLevelDao extends DatabaseAccessor<AppDatabase>
    with _$UserLevelDaoMixin {
  UserLevelDao(super.db);

  Future<UserLevel?> getByUserId(int userId) async {
    final rows =
        await (select(userLevels)
              ..where((t) => t.userId.equals(userId))
              ..limit(1))
            .get();
    return rows.isEmpty ? null : rows.first;
  }

  Stream<UserLevel?> watchByUserId(int userId) => (select(userLevels)
        ..where((t) => t.userId.equals(userId))
        ..limit(1))
      .watch()
      .map((rows) => rows.isEmpty ? null : rows.first);

  Future<int> insertLevel(UserLevelsCompanion entry) =>
      into(userLevels).insert(entry);

  Future<bool> updateLevel(UserLevel entry) =>
      update(userLevels).replace(entry);
}
