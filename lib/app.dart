import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'presentation/features/auth/login_page.dart';
import 'presentation/features/auth/register_page.dart';
import 'presentation/features/home/home_page.dart';
import 'presentation/features/onboarding/onboarding_page.dart';
import 'presentation/features/settings/settings_page.dart';
import 'presentation/features/splash/splash_page.dart';
import 'presentation/routes/app_routes.dart';
import 'presentation/themes/app_theme.dart';
import 'presentation/providers/locale_provider.dart';

/// Raíz de la aplicación
class FitKitchenApp extends ConsumerWidget {
  const FitKitchenApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localeState = ref.watch(localeProvider);

    return MaterialApp(
      title: 'FitKitchen',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      locale: localeState.locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
      ],
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => const SplashPage(),
        AppRoutes.login: (context) => const LoginPage(),
        AppRoutes.register: (context) => const RegisterPage(),
        AppRoutes.onboarding: (context) => const OnboardingPage(),
        AppRoutes.home: (context) => const HomePage(),
        AppRoutes.settings: (context) => const SettingsPage(),
      },
    );
  }
}
