import 'package:equatable/equatable.dart';

/// Tema de la aplicación
enum AppTheme {
  light,
  dark,
  system;

  String get displayName {
    switch (this) {
      case AppTheme.light:
        return 'Claro';
      case AppTheme.dark:
        return 'Oscuro';
      case AppTheme.system:
        return 'Sistema';
    }
  }
}

/// Sistema de medición
enum MeasurementSystem {
  metric,
  imperial;

  String get displayName {
    switch (this) {
      case MeasurementSystem.metric:
        return 'Métrico (kg, cm)';
      case MeasurementSystem.imperial:
        return 'Imperial (lb, in)';
    }
  }
}

/// Configuración del usuario
class UserSettings extends Equatable {
  final String userId;
  final AppTheme theme;
  final String language;
  final bool notificationsEnabled;
  final DateTime dailyReminderTime;
  final bool weeklyReportEnabled;
  final MeasurementSystem measurementSystem;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserSettings({
    required this.userId,
    this.theme = AppTheme.light,
    this.language = 'es',
    this.notificationsEnabled = true,
    required this.dailyReminderTime,
    this.weeklyReportEnabled = true,
    this.measurementSystem = MeasurementSystem.metric,
    required this.createdAt,
    required this.updatedAt,
  });

  UserSettings copyWith({
    String? userId,
    AppTheme? theme,
    String? language,
    bool? notificationsEnabled,
    DateTime? dailyReminderTime,
    bool? weeklyReportEnabled,
    MeasurementSystem? measurementSystem,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserSettings(
      userId: userId ?? this.userId,
      theme: theme ?? this.theme,
      language: language ?? this.language,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      dailyReminderTime: dailyReminderTime ?? this.dailyReminderTime,
      weeklyReportEnabled: weeklyReportEnabled ?? this.weeklyReportEnabled,
      measurementSystem: measurementSystem ?? this.measurementSystem,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        userId,
        theme,
        language,
        notificationsEnabled,
        dailyReminderTime,
        weeklyReportEnabled,
        measurementSystem,
        createdAt,
        updatedAt,
      ];
}
