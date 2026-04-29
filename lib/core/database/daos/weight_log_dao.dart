import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/weight_logs.dart';

part 'weight_log_dao.g.dart';

@DriftAccessor(tables: [WeightLogs])
class WeightLogDao extends DatabaseAccessor<AppDatabase>
    with _$WeightLogDaoMixin {
  WeightLogDao(super.db);

  Future<List<WeightLog>> getAllForUser(int userId) =>
      (select(weightLogs)
            ..where((w) => w.userId.equals(userId))
            ..orderBy([(w) => OrderingTerm.desc(w.loggedAt)]))
          .get();

  Stream<List<WeightLog>> watchAllForUser(int userId) =>
      (select(weightLogs)
            ..where((w) => w.userId.equals(userId))
            ..orderBy([(w) => OrderingTerm.desc(w.loggedAt)]))
          .watch();

  Future<WeightLog?> getLatestForUser(int userId) =>
      (select(weightLogs)
            ..where((w) => w.userId.equals(userId))
            ..orderBy([(w) => OrderingTerm.desc(w.loggedAt)])
            ..limit(1))
          .getSingleOrNull();

  Future<int> insertLog(WeightLogsCompanion entry) =>
      into(weightLogs).insert(entry);

  Future<int> deleteLog(int id) =>
      (delete(weightLogs)..where((w) => w.id.equals(id))).go();
}
