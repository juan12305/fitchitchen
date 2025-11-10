import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Estado del locale
class LocaleState {
  final Locale locale;
  final bool isLoading;

  const LocaleState({
    required this.locale,
    this.isLoading = false,
  });

  LocaleState copyWith({
    Locale? locale,
    bool? isLoading,
  }) {
    return LocaleState(
      locale: locale ?? this.locale,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// Notifier para el locale
class LocaleNotifier extends StateNotifier<LocaleState> {
  static const String _localeKey = 'app_locale';

  LocaleNotifier() : super(const LocaleState(locale: Locale('es'))) {
    _loadLocale();
  }

  /// Carga el locale guardado
  Future<void> _loadLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final languageCode = prefs.getString(_localeKey) ?? 'es';
      state = LocaleState(locale: Locale(languageCode));
    } catch (e) {
      // Si hay error, usar español por defecto
      state = const LocaleState(locale: Locale('es'));
    }
  }

  /// Cambia el locale
  Future<void> setLocale(Locale locale) async {
    try {
      state = state.copyWith(isLoading: true);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localeKey, locale.languageCode);

      state = LocaleState(locale: locale);
    } catch (e) {
      // Mantener el locale actual si hay error
      state = state.copyWith(isLoading: false);
    }
  }

  /// Alterna entre inglés y español
  Future<void> toggleLocale() async {
    final newLocale = state.locale.languageCode == 'es'
        ? const Locale('en')
        : const Locale('es');
    await setLocale(newLocale);
  }
}

/// Provider del locale
final localeProvider = StateNotifierProvider<LocaleNotifier, LocaleState>(
  (ref) => LocaleNotifier(),
);
