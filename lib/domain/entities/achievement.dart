import 'package:equatable/equatable.dart';

/// Tipos de requisitos para logros
enum AchievementRequirementType {
  recipesGenerated,
  daysPlanned,
  daysLogged,
  earlyLogin,
  recipesShared,
  favoritesAdded,
  streakDays;

  String get displayName {
    switch (this) {
      case AchievementRequirementType.recipesGenerated:
        return 'Recetas generadas';
      case AchievementRequirementType.daysPlanned:
        return 'Días planificados';
      case AchievementRequirementType.daysLogged:
        return 'Días registrados';
      case AchievementRequirementType.earlyLogin:
        return 'Inicio temprano';
      case AchievementRequirementType.recipesShared:
        return 'Recetas compartidas';
      case AchievementRequirementType.favoritesAdded:
        return 'Favoritos agregados';
      case AchievementRequirementType.streakDays:
        return 'Racha de días';
    }
  }
}

/// Representa un logro disponible en la aplicación
class Achievement extends Equatable {
  final String id;
  final String code;
  final String title;
  final String description;
  final String icon;
  final AchievementRequirementType requirementType;
  final int requirementValue;
  final DateTime createdAt;

  const Achievement({
    required this.id,
    required this.code,
    required this.title,
    required this.description,
    required this.icon,
    required this.requirementType,
    required this.requirementValue,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        code,
        title,
        description,
        icon,
        requirementType,
        requirementValue,
        createdAt,
      ];
}

/// Representa un logro desbloqueado por el usuario
class UserAchievement extends Equatable {
  final String id;
  final String userId;
  final String achievementId;
  final Achievement achievement;
  final DateTime unlockedAt;

  const UserAchievement({
    required this.id,
    required this.userId,
    required this.achievementId,
    required this.achievement,
    required this.unlockedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        achievementId,
        achievement,
        unlockedAt,
      ];
}
