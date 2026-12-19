import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback/bloc/auth_event.dart';
import 'package:user_feedback/bloc/auth_state.dart';
import 'package:user_feedback/core/service_locator.dart';
import 'package:user_feedback/services/auth_service.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService = sl<AuthService>();

  AuthBloc() : super(AuthInitial()) {
    on<GoogleSignInRequested>(((event, emit) async {
      if (state is AuthLoading) return;
      emit(AuthLoading());
      try {
        final user = await _authService.signInWithGoogle();
        if (user != null) {
          emit(AuthSuccess(user));
        } else {
          emit(AuthFailure('Sign In Cancelled'));
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    }));
  }
}
