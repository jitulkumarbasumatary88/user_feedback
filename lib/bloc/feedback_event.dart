abstract class FeedbackEvent {}

class SaveUserDetails extends FeedbackEvent {
  final String firstName, lastName, phone, email;
  SaveUserDetails({
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.email,
  });
}

class SaveBugDetails extends FeedbackEvent {
  final String topic, description;
  SaveBugDetails({required this.topic, required this.description});
}

class SubmitFeedback extends FeedbackEvent {
  final List<String> filePaths;
  SubmitFeedback({required this.filePaths});
}

class ExportCsvRequested extends FeedbackEvent {}
