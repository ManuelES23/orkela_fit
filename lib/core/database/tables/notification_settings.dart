import 'package:drift/drift.dart';

class NotificationSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get userId => integer()();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  IntColumn get hour => integer().withDefault(const Constant(8))();
  IntColumn get minute => integer().withDefault(const Constant(0))();
  TextColumn get daysOfWeek =>
      text().withDefault(const Constant('[1,2,3,4,5]'))();
  IntColumn get reminderMinutesBefore =>
      integer().withDefault(const Constant(15))();
}
