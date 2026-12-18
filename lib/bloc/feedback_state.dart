class FeedbackState {
  final String firstName, lastName, phone, email, topic, description;
  final bool isLoading, isSuccess;
  final String? error;
  final String? exportedFile;

  const FeedbackState({
    this.firstName = '',
    this.lastName = '',
    this.phone = '',
    this.email = '',
    this.topic = '',
    this.description = '',
    this.isLoading = false,
    this.isSuccess = false,
    this.error,
    this.exportedFile,
  });

  FeedbackState copyWith({
    String? firstName,
    String? lastName,
    String? phone,
    String? email,
    String? topic,
    String? description,
    bool? isLoading,
    bool? isSuccess,
    String? error,
    String? exportedFile,
  }) {
    return FeedbackState(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      topic: topic ?? this.topic,
      description: description ?? this.description,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error,
      exportedFile: exportedFile,
    );
  }
}
