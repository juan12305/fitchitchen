import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../routes/app_routes.dart';
import '../../../domain/repositories/profile_repository.dart';
import '../../../core/di/injection.dart';

/// Pantalla de Splash
class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  Future<void> _checkAuthAndNavigate() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final authState = ref.read(authProvider);

    if (authState.isAuthenticated && authState.userId != null) {
      // Verificar si tiene perfil
      final profileRepo = getIt<ProfileRepository>();
      final hasProfileResult = await profileRepo.hasProfile(authState.userId!);

      hasProfileResult.fold(
        (failure) {
          // Error, ir a login
          Navigator.of(context).pushReplacementNamed(AppRoutes.login);
        },
        (hasProfile) {
          if (hasProfile) {
            // Cargar perfil y ir a home
            ref.read(profileProvider.notifier).loadProfile(authState.userId!);
            Navigator.of(context).pushReplacementNamed(AppRoutes.home);
          } else {
            // Ir a onboarding
            Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
          }
        },
      );
    } else {
      // No autenticado, ir a login
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.restaurant_menu,
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 24),
            Text(
              'FitKitchen',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Nutrición personalizada con IA',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white70,
                  ),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
