import 'package:equatable/equatable.dart';
import 'meal_plan.dart';

/// Representa un registro de nutrición diaria
class NutritionLog extends Equatable {
  final String id;
  final String userId;
  final DateTime date;
  final int calories;
  final double protein;
  final double carbs;
  final double fats;
  final MealType mealType;
  final String? recipeId;
  final DateTime createdAt;

  const NutritionLog({
    required this.id,
    required this.userId,
    required this.date,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.mealType,
    this.recipeId,
    required this.createdAt,
  });

  NutritionLog copyWith({
    String? id,
    String? userId,
    DateTime? date,
    int? calories,
    double? protein,
    double? carbs,
    double? fats,
    MealType? mealType,
    String? recipeId,
    DateTime? createdAt,
  }) {
    return NutritionLog(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fats: fats ?? this.fats,
      mealType: mealType ?? this.mealType,
      recipeId: recipeId ?? this.recipeId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        date,
        calories,
        protein,
        carbs,
        fats,
        mealType,
        recipeId,
        createdAt,
      ];
}

/// Resumen de nutrición diaria
class DailyNutritionSummary extends Equatable {
  final DateTime date;
  final int totalCalories;
  final double totalProtein;
  final double totalCarbs;
  final double totalFats;
  final List<NutritionLog> logs;

  const DailyNutritionSummary({
    required this.date,
    required this.totalCalories,
    required this.totalProtein,
    required this.totalCarbs,
    required this.totalFats,
    required this.logs,
  });

  @override
  List<Object?> get props => [
        date,
        totalCalories,
        totalProtein,
        totalCarbs,
        totalFats,
        logs,
      ];
}
