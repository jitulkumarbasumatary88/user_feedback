import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
part 'app_database.g.dart';

class FeedbackEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerEmail => text()();
  TextColumn get firstName => text()();
  TextColumn get lastName => text()();
  TextColumn get phone => text()();
  TextColumn get email => text()();
  TextColumn get topic => text()();
  TextColumn get description => text()();
  TextColumn get deviceInfo => text()();
  TextColumn get mediaPaths => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [FeedbackEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'user_feedback_db'));

  @override
  int get schemaVersion => 1;
}
