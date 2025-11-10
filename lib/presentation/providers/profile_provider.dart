import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/di/injection.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/usecases/get_profile.dart';
import '../../domain/usecases/save_profile.dart';

/// Estado del perfil
class ProfileState {
  final bool isLoading;
  final UserProfile? profile;
  final String? error;

  ProfileState({
    this.isLoading = false,
    this.profile,
    this.error,
  });

  ProfileState copyWith({
    bool? isLoading,
    UserProfile? profile,
    String? error,
  }) {
    return ProfileState(
      isLoading: isLoading ?? this.isLoading,
      profile: profile ?? this.profile,
      error: error,
    );
  }
}

/// Notificador de perfil
class ProfileNotifier extends StateNotifier<ProfileState> {
  final GetProfile getProfileUseCase;
  final SaveProfile saveProfileUseCase;

  ProfileNotifier({
    required this.getProfileUseCase,
    required this.saveProfileUseCase,
  }) : super(ProfileState());

  /// Obtiene el perfil del usuario
  Future<void> loadProfile(String userId) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await getProfileUseCase(userId);

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message,
        );
      },
      (profile) {
        state = state.copyWith(
          isLoading: false,
          profile: profile,
          error: null,
        );
      },
    );
  }

  /// Guarda el perfil del usuario
  Future<bool> saveProfile(UserProfile profile) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await saveProfileUseCase(profile);

    return result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message,
        );
        return false;
      },
      (_) {
        state = state.copyWith(
          isLoading: false,
          profile: profile,
          error: null,
        );
        return true;
      },
    );
  }

  /// Limpia el estado del perfil
  void clearProfile() {
    state = ProfileState();
  }
}

/// Provider de perfil
final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  return ProfileNotifier(
    getProfileUseCase: getIt<GetProfile>(),
    saveProfileUseCase: getIt<SaveProfile>(),
  );
});
