import 'package:drift/drift.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback/core/service_locator.dart';
import 'package:user_feedback/database/app_database.dart';
import 'package:user_feedback/services/auth_service.dart';
import 'package:user_feedback/services/db_service.dart';
import 'package:user_feedback/services/storage_service.dart';

import 'feedback_event.dart';
import 'feedback_state.dart';

class FeedbackBloc extends Bloc<FeedbackEvent, FeedbackState> {
  final _db = sl<DbService>();
  final _auth = sl<AuthService>();
  final _storage = sl<StorageService>();

  FeedbackBloc() : super(const FeedbackState()) {
    on<SaveUserDetails>((event, emit) {
      emit(
        state.copyWith(
          firstName: event.firstName,
          lastName: event.lastName,
          phone: event.phone,
          email: event.email,
          isLoading: false,
          isSuccess: false,
        ),
      );
    });

    on<SaveBugDetails>((event, emit) {
      emit(state.copyWith(topic: event.topic, description: event.description));
    });

    on<SubmitFeedback>((event, emit) async {
      if (state.isLoading) return;
      emit(state.copyWith(isLoading: true, isSuccess: false));
      try {
        final device = await _storage.getDeviceInfo();
        final savedPaths = <String>[];
        for (final path in event.filePaths) {
          savedPaths.add(await _storage.saveMediaToDownloads(path));
        }

        await _db.insertFeedback(
          FeedbackEntriesCompanion(
            ownerEmail: Value(_auth.currentUser?.email ?? 'Unknown'),
            firstName: Value(state.firstName),
            lastName: Value(state.lastName),
            phone: Value(state.phone),
            email: Value(state.email),
            topic: Value(state.topic),
            description: Value(state.description),
            deviceInfo: Value(device),
            mediaPaths: Value(savedPaths.join(', ')),
          ),
        );
        emit(state.copyWith(isLoading: false, isSuccess: true));
      } catch (e) {
        emit(state.copyWith(isLoading: false, error: e.toString()));
      }
    });

    on<ExportCsvRequested>((event, emit) async {
      if (state.isLoading) return;
      emit(state.copyWith(isLoading: true));
      try {
        final verified = await _storage.authenticateOwner();
        if (!verified) {
          emit(
            state.copyWith(isLoading: false, error: 'Authentication failed'),
          );
          return;
        }
        final items = await _db.getAllFeedbacks();
        if (items.isEmpty) {
          emit(
            state.copyWith(isLoading: false, error: 'No feedback to export'),
          );
          return;
        }
        final fileName = await _storage.exportCsvToDownloads(items);
        emit(state.copyWith(isLoading: false, exportedFile: fileName));
      } catch (e) {
        emit(state.copyWith(isLoading: false, error: e.toString()));
      }
    });
  }
}
