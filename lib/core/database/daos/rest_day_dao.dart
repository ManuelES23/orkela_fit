import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/rest_days.dart';

part 'rest_day_dao.g.dart';

@DriftAccessor(tables: [RestDays])
class RestDayDao extends DatabaseAccessor<AppDatabase> with _$RestDayDaoMixin {
  RestDayDao(super.db);

  Future<List<RestDay>> getAllForUser(int userId) =>
      (select(restDays)
            ..where((r) => r.userId.equals(userId))
            ..orderBy([(r) => OrderingTerm.desc(r.date)]))
          .get();

  Stream<List<RestDay>> watchAllForUser(int userId) =>
      (select(restDays)
            ..where((r) => r.userId.equals(userId))
            ..orderBy([(r) => OrderingTerm.desc(r.date)]))
          .watch();

  Future<List<RestDay>> getByDateRange(
    int userId,
    DateTime start,
    DateTime end,
  ) =>
      (select(restDays)..where(
        (r) =>
            r.userId.equals(userId) &
            r.date.isBiggerOrEqualValue(start) &
            r.date.isSmallerOrEqualValue(end),
      )).get();

  Future<RestDay?> getByDate(int userId, DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    final nextDay = normalized.add(const Duration(days: 1));
    return (select(restDays)
          ..where(
            (r) =>
                r.userId.equals(userId) &
                r.date.isBiggerOrEqualValue(normalized) &
                r.date.isSmallerThanValue(nextDay),
          )
          ..limit(1))
        .getSingleOrNull();
  }

  Future<int> insertRestDay(RestDaysCompanion entry) =>
      into(restDays).insert(entry);

  Future<int> deleteRestDay(int id) =>
      (delete(restDays)..where((r) => r.id.equals(id))).go();

  Future<int> deleteByDate(int userId, DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    final nextDay = normalized.add(const Duration(days: 1));
    return (delete(restDays)..where(
      (r) =>
          r.userId.equals(userId) &
          r.date.isBiggerOrEqualValue(normalized) &
          r.date.isSmallerThanValue(nextDay),
    )).go();
  }
}
