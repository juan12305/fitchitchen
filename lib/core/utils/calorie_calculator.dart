import '../../domain/entities/user_profile.dart';

/// Calculadora de calorías basada en el perfil del usuario
class CalorieCalculator {
  /// Calcula el TMB (Tasa Metabólica Basal) usando la fórmula de Mifflin-St Jeor
  static double calculateBMR(UserProfile profile) {
    // Asumimos género masculino por defecto (puedes agregar campo gender al perfil)
    // Fórmula Mifflin-St Jeor para hombres: (10 × peso en kg) + (6.25 × altura en cm) - (5 × edad) + 5
    // Para mujeres: (10 × peso en kg) + (6.25 × altura en cm) - (5 × edad) - 161

    // Por ahora usamos fórmula de hombres (puedes modificar según necesites)
    final bmr = (10 * profile.weight) + (6.25 * profile.height) - (5 * 30) + 5;
    return bmr;
  }

  /// Calcula el TDEE (Total Daily Energy Expenditure)
  static double calculateTDEE(UserProfile profile) {
    final bmr = calculateBMR(profile);

    // Multiplicadores según nivel de actividad física
    final activityMultipliers = {
      1: 1.2,   // Sedentario
      2: 1.375, // Ligeramente activo
      3: 1.55,  // Moderadamente activo
      4: 1.725, // Muy activo
      5: 1.9,   // Extremadamente activo
    };

    final multiplier = activityMultipliers[profile.physicalActivity] ?? 1.2;
    return bmr * multiplier;
  }

  /// Calcula las calorías objetivo según el objetivo del usuario
  static int calculateTargetCalories(UserProfile profile) {
    final tdee = calculateTDEE(profile);

    switch (profile.objective) {
      case UserObjective.loseWeight:
        // Déficit de 20% para perder peso
        return (tdee * 0.8).round();

      case UserObjective.gainWeight:
        // Superávit de 10% para ganar peso
        return (tdee * 1.1).round();

      case UserObjective.gainMuscle:
        // Superávit de 15% para ganar músculo
        return (tdee * 1.15).round();

      case UserObjective.maintain:
      default:
        // Mantenimiento
        return tdee.round();
    }
  }

  /// Calcula el porcentaje de calorías consumidas
  static double calculateCaloriePercentage(int consumed, int target) {
    if (target == 0) return 0;
    return (consumed / target) * 100;
  }

  /// Obtiene el color para la barra de progreso según el porcentaje
  static int getProgressColor(double percentage) {
    if (percentage < 70) {
      return 0xFF4CAF50; // Verde - Bajo
    } else if (percentage < 90) {
      return 0xFFFFA726; // Naranja - Cerca
    } else if (percentage <= 110) {
      return 0xFF66BB6A; // Verde claro - Perfecto
    } else if (percentage <= 130) {
      return 0xFFFF9800; // Naranja - Ligeramente sobre
    } else {
      return 0xFFF44336; // Rojo - Muy sobre
    }
  }

  /// Calcula los objetivos de macronutrientes según el objetivo del usuario
  static MacroGoals calculateMacroGoals(UserProfile profile) {
    final targetCalories = calculateTargetCalories(profile);

    // Distribución de macros según objetivo
    double proteinPercentage;
    double carbsPercentage;
    double fatsPercentage;

    switch (profile.objective) {
      case UserObjective.loseWeight:
        // Alto en proteínas, moderado en carbos, bajo en grasas
        proteinPercentage = 0.35;
        carbsPercentage = 0.40;
        fatsPercentage = 0.25;
        break;

      case UserObjective.gainMuscle:
        // Muy alto en proteínas, alto en carbos, moderado en grasas
        proteinPercentage = 0.30;
        carbsPercentage = 0.45;
        fatsPercentage = 0.25;
        break;

      case UserObjective.gainWeight:
        // Alto en proteínas, muy alto en carbos, moderado en grasas
        proteinPercentage = 0.25;
        carbsPercentage = 0.50;
        fatsPercentage = 0.25;
        break;

      case UserObjective.maintain:
      default:
        // Balanceado
        proteinPercentage = 0.30;
        carbsPercentage = 0.40;
        fatsPercentage = 0.30;
    }

    // Convertir de calorías a gramos
    // Proteínas y carbos: 4 cal/g, Grasas: 9 cal/g
    final proteinGrams = (targetCalories * proteinPercentage) / 4;
    final carbsGrams = (targetCalories * carbsPercentage) / 4;
    final fatsGrams = (targetCalories * fatsPercentage) / 9;

    return MacroGoals(
      protein: proteinGrams,
      carbs: carbsGrams,
      fats: fatsGrams,
      calories: targetCalories,
    );
  }
}

/// Objetivos de macronutrientes diarios
class MacroGoals {
  final double protein;
  final double carbs;
  final double fats;
  final int calories;

  const MacroGoals({
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.calories,
  });
}
