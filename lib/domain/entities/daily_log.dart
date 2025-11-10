import 'package:equatable/equatable.dart';
import 'recipe.dart';

/// Registro diario de consumo de calorías y macros
class DailyLog extends Equatable {
  final String id;
  final String userId;
  final DateTime date;
  final int caloriesConsumed;
  final double proteinConsumed;
  final double carbsConsumed;
  final double fatsConsumed;
  final int caloriesGoal;
  final double proteinGoal;
  final double carbsGoal;
  final double fatsGoal;
  final List<String> consumedRecipeIds; // IDs de recetas consumidas
  final DateTime createdAt;
  final DateTime updatedAt;

  const DailyLog({
    required this.id,
    required this.userId,
    required this.date,
    required this.caloriesConsumed,
    required this.proteinConsumed,
    required this.carbsConsumed,
    required this.fatsConsumed,
    required this.caloriesGoal,
    required this.proteinGoal,
    required this.carbsGoal,
    required this.fatsGoal,
    required this.consumedRecipeIds,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Calcula el porcentaje de progreso de calorías
  double get caloriesProgress {
    if (caloriesGoal == 0) return 0;
    return (caloriesConsumed / caloriesGoal).clamp(0.0, 1.0);
  }

  /// Calcula el porcentaje de progreso de proteínas
  double get proteinProgress {
    if (proteinGoal == 0) return 0;
    return (proteinConsumed / proteinGoal).clamp(0.0, 1.0);
  }

  /// Calcula el porcentaje de progreso de carbohidratos
  double get carbsProgress {
    if (carbsGoal == 0) return 0;
    return (carbsConsumed / carbsGoal).clamp(0.0, 1.0);
  }

  /// Calcula el porcentaje de progreso de grasas
  double get fatsProgress {
    if (fatsGoal == 0) return 0;
    return (fatsConsumed / fatsGoal).clamp(0.0, 1.0);
  }

  /// Calorías restantes
  int get caloriesRemaining => caloriesGoal - caloriesConsumed;

  /// Verifica si se ha alcanzado el objetivo de calorías
  bool get isGoalReached => caloriesConsumed >= caloriesGoal;

  DailyLog copyWith({
    String? id,
    String? userId,
    DateTime? date,
    int? caloriesConsumed,
    double? proteinConsumed,
    double? carbsConsumed,
    double? fatsConsumed,
    int? caloriesGoal,
    double? proteinGoal,
    double? carbsGoal,
    double? fatsGoal,
    List<String>? consumedRecipeIds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DailyLog(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      caloriesConsumed: caloriesConsumed ?? this.caloriesConsumed,
      proteinConsumed: proteinConsumed ?? this.proteinConsumed,
      carbsConsumed: carbsConsumed ?? this.carbsConsumed,
      fatsConsumed: fatsConsumed ?? this.fatsConsumed,
      caloriesGoal: caloriesGoal ?? this.caloriesGoal,
      proteinGoal: proteinGoal ?? this.proteinGoal,
      carbsGoal: carbsGoal ?? this.carbsGoal,
      fatsGoal: fatsGoal ?? this.fatsGoal,
      consumedRecipeIds: consumedRecipeIds ?? this.consumedRecipeIds,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    date,
    caloriesConsumed,
    proteinConsumed,
    carbsConsumed,
    fatsConsumed,
    caloriesGoal,
    proteinGoal,
    carbsGoal,
    fatsGoal,
    consumedRecipeIds,
    createdAt,
    updatedAt,
  ];
}

/// Resumen de múltiples días para el historial
class DailyLogSummary extends Equatable {
  final DateTime date;
  final int caloriesConsumed;
  final int caloriesGoal;
  final int recipesConsumed;
  final bool goalReached;

  const DailyLogSummary({
    required this.date,
    required this.caloriesConsumed,
    required this.caloriesGoal,
    required this.recipesConsumed,
    required this.goalReached,
  });

  @override
  List<Object?> get props => [
    date,
    caloriesConsumed,
    caloriesGoal,
    recipesConsumed,
    goalReached,
  ];
}

/// Estadísticas agregadas por tipo de comida para el día actual
class DailyMealStat extends Equatable {
  final MealType mealType;
  final int recipeCount;
  final int totalCalories;
  final int consumedCount;
  final int consumedCalories;

  const DailyMealStat({
    required this.mealType,
    required this.recipeCount,
    required this.totalCalories,
    required this.consumedCount,
    required this.consumedCalories,
  });

  /// Porcentaje de recetas consumidas respecto al total generado
  double get completionRatio {
    if (recipeCount == 0) return 0;
    return (consumedCount / recipeCount).clamp(0, 1);
  }

  /// Promedio de calorías por receta dentro del tipo de comida
  double get averageCaloriesPerRecipe {
    if (recipeCount == 0) return 0;
    return totalCalories / recipeCount;
  }

  bool get isFullyConsumed => consumedCount >= recipeCount && recipeCount > 0;

  @override
  List<Object?> get props => [
    mealType,
    recipeCount,
    totalCalories,
    consumedCount,
    consumedCalories,
  ];
}
