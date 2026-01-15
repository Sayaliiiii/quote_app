import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repository/auth_repo.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthenticationState> {
  final AuthRepository repo;

  AuthBloc(this.repo) : super(AuthenticationState.initial()) {
    final user = repo.currentUser;
    if (user != null) {
      emit(state.copyWith(isAuthenticated: true));
    }

    on<SignUpRequested>(_signup);
    on<LoginRequested>(_login);
    on<LogoutRequested>(_logout);
    on<ResetPasswordRequested>(_resetPassword);
  }

  Future<void> _signup(SignUpRequested e, Emitter emit) async {
    if (e.name.isEmpty || e.email.isEmpty || e.password.length < 6) {
      emit(state.copyWith(error: "Invalid signup details"));
      return;
    }

    emit(state.copyWith(isLoading: true, error: null));

    try {
      final res = await repo.signUp(e.email, e.password);
      final userId = res.user!.id;

      await repo.createProfile(userId, e.name);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("userId", userId);
      await prefs.setString("email", e.email);
      await prefs.setString("name", e.name);

      emit(state.copyWith(isAuthenticated: true, isLoading: false));
    } catch (e) {
      emit(state.copyWith(
        error: e.toString(),
        isLoading: false,
      ));
    }
  }

  Future<void> _login(LoginRequested e, Emitter emit) async {
    if (e.email.isEmpty || e.password.isEmpty) {
      emit(state.copyWith(error: "Email & password required"));
      return;
    }

    emit(state.copyWith(isLoading: true, error: null));

    try {
      await repo.signIn(e.email, e.password);
      emit(state.copyWith(isAuthenticated: true, isLoading: false));
    } catch (e) {
      emit(state.copyWith(
        error: "Invalid credentials",
        isLoading: false,
      ));
    }
  }

  Future<void> _logout(LogoutRequested e, Emitter emit) async {
    await repo.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    emit(AuthenticationState.initial());
  }

  Future<void> _resetPassword(
      ResetPasswordRequested e, Emitter emit) async {
    if (e.email.isEmpty) {
      emit(state.copyWith(error: "Enter email"));
      return;
    }

    emit(state.copyWith(
      isLoading: true,
      error: null,
      passwordResetEmailSent: false,
    ));

    try {
      await repo.resetPassword(e.email);
      emit(state.copyWith(
        isLoading: false,
        passwordResetEmailSent: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        error: "Reset failed",
        isLoading: false,
      ));
    }
  }
}
