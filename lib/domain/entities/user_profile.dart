import 'package:equatable/equatable.dart';

/// Representa el perfil nutricional del usuario
class UserProfile extends Equatable {
  final String id;
  final String email;
  final String name;
  final int height; // en centímetros
  final double weight; // en kilogramos
  final UserObjective objective;
  final int physicalActivity; // 1-5
  final int meals; // número de comidas por día

  const UserProfile({
    required this.id,
    required this.email,
    required this.name,
    required this.height,
    required this.weight,
    required this.objective,
    required this.physicalActivity,
    required this.meals,
  });

  @override
  List<Object?> get props => [id, email, name, height, weight, objective, physicalActivity, meals];
}

/// Objetivos físicos del usuario
enum UserObjective {
  loseWeight('lose_weight', 'Perder peso'),
  gainWeight('gain_weight', 'Ganar peso'),
  gainMuscle('gain_muscle', 'Ganar masa muscular'),
  maintain('maintain', 'Mantener peso');

  final String value;
  final String displayName;

  const UserObjective(this.value, this.displayName);

  static UserObjective fromString(String value) {
    return UserObjective.values.firstWhere(
      (e) => e.value == value,
      orElse: () => UserObjective.maintain,
    );
  }
}
