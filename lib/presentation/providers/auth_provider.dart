import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/di/injection.dart';
import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_out.dart';
import '../../domain/usecases/sign_up.dart';

/// Estado de autenticación
class AuthState {
  final bool isLoading;
  final String? userId;
  final String? error;
  final bool isAuthenticated;

  AuthState({
    this.isLoading = false,
    this.userId,
    this.error,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    bool? isLoading,
    String? userId,
    String? error,
    bool? isAuthenticated,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      userId: userId ?? this.userId,
      error: error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

/// Notificador de autenticación
class AuthNotifier extends StateNotifier<AuthState> {
  final SignIn signInUseCase;
  final SignUp signUpUseCase;
  final SignOut signOutUseCase;
  final GetCurrentUser getCurrentUserUseCase;

  AuthNotifier({
    required this.signInUseCase,
    required this.signUpUseCase,
    required this.signOutUseCase,
    required this.getCurrentUserUseCase,
  }) : super(AuthState()) {
    checkAuth();
  }

  /// Verifica si hay un usuario autenticado
  Future<void> checkAuth() async {
    state = state.copyWith(isLoading: true);

    final result = await getCurrentUserUseCase();

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          isAuthenticated: false,
        );
      },
      (userId) {
        state = state.copyWith(
          isLoading: false,
          userId: userId,
          isAuthenticated: userId != null,
        );
      },
    );
  }

  /// Inicia sesión
  Future<bool> signIn(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await signInUseCase(email: email, password: password);

    return result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message,
        );
        return false;
      },
      (userId) {
        state = state.copyWith(
          isLoading: false,
          userId: userId,
          isAuthenticated: true,
          error: null,
        );
        return true;
      },
    );
  }

  /// Registra un nuevo usuario
  Future<bool> signUp(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await signUpUseCase(email: email, password: password);

    return result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message,
        );
        return false;
      },
      (userId) {
        state = state.copyWith(
          isLoading: false,
          userId: userId,
          isAuthenticated: true,
          error: null,
        );
        return true;
      },
    );
  }

  /// Cierra sesión
  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);

    await signOutUseCase();

    state = AuthState(); // Reset al estado inicial
  }
}

/// Provider de autenticación
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    signInUseCase: getIt<SignIn>(),
    signUpUseCase: getIt<SignUp>(),
    signOutUseCase: getIt<SignOut>(),
    getCurrentUserUseCase: getIt<GetCurrentUser>(),
  );
});
