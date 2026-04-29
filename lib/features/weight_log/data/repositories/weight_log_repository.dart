import 'package:drift/drift.dart';
import 'package:orkela_fit/core/database/app_database.dart';

class WeightLogRepository {
  const WeightLogRepository({required AppDatabase db}) : _db = db;

  final AppDatabase _db;

  Stream<List<WeightLog>> watchLogs() async* {
    final profile = await _db.userProfileDao.getProfile();
    if (profile == null) {
      yield [];
      return;
    }
    yield* _db.weightLogDao.watchAllForUser(profile.id);
  }

  Future<List<WeightLog>> getLogs() async {
    final profile = await _db.userProfileDao.getProfile();
    if (profile == null) return [];
    return _db.weightLogDao.getAllForUser(profile.id);
  }

  Future<void> addLog(double weight) async {
    final profile = await _db.userProfileDao.getProfile();
    if (profile == null) return;
    await _db.weightLogDao.insertLog(
      WeightLogsCompanion(userId: Value(profile.id), weight: Value(weight)),
    );
    // Update profile weight so the profile page reflects the latest value
    await _db.userProfileDao.updateProfile(
      profile.copyWith(weight: Value(weight)),
    );
  }

  Future<void> deleteLog(int id) async {
    await _db.weightLogDao.deleteLog(id);
  }
}
