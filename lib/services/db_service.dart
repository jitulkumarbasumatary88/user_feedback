import 'package:user_feedback/database/app_database.dart';

class DbService {
  final AppDatabase _db;
  DbService(this._db);

  Future<int> insertFeedback(FeedbackEntriesCompanion entry) {
    return _db.into(_db.feedbackEntries).insert(entry);
  }

  Future<List<FeedbackEntry>> getAllFeedbacks() {
    return _db.select(_db.feedbackEntries).get();
  }
}
