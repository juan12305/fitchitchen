import '../../domain/entities/daily_log.dart';
import '../../domain/entities/recipe.dart';

/// Modelo de DailyLog para serialización con Supabase
class DailyLogModel {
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
  final List<String> consumedRecipeIds;
  final DateTime createdAt;
  final DateTime updatedAt;

  const DailyLogModel({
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

  /// Convierte desde JSON de Supabase
  factory DailyLogModel.fromJson(Map<String, dynamic> json) {
    return DailyLogModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      date: DateTime.parse(json['date'] as String),
      caloriesConsumed: json['calories_consumed'] as int,
      proteinConsumed: (json['protein_consumed'] as num).toDouble(),
      carbsConsumed: (json['carbs_consumed'] as num).toDouble(),
      fatsConsumed: (json['fats_consumed'] as num).toDouble(),
      caloriesGoal: json['calories_goal'] as int,
      proteinGoal: (json['protein_goal'] as num).toDouble(),
      carbsGoal: (json['carbs_goal'] as num).toDouble(),
      fatsGoal: (json['fats_goal'] as num).toDouble(),
      consumedRecipeIds:
          (json['consumed_recipe_ids'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  /// Convierte a JSON para Supabase
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'date': date.toIso8601String().split('T')[0], // Solo la fecha
      'calories_consumed': caloriesConsumed,
      'protein_consumed': proteinConsumed,
      'carbs_consumed': carbsConsumed,
      'fats_consumed': fatsConsumed,
      'calories_goal': caloriesGoal,
      'protein_goal': proteinGoal,
      'carbs_goal': carbsGoal,
      'fats_goal': fatsGoal,
      'consumed_recipe_ids': consumedRecipeIds,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  /// Convierte a entidad de dominio
  DailyLog toEntity() {
    return DailyLog(
      id: id,
      userId: userId,
      date: date,
      caloriesConsumed: caloriesConsumed,
      proteinConsumed: proteinConsumed,
      carbsConsumed: carbsConsumed,
      fatsConsumed: fatsConsumed,
      caloriesGoal: caloriesGoal,
      proteinGoal: proteinGoal,
      carbsGoal: carbsGoal,
      fatsGoal: fatsGoal,
      consumedRecipeIds: consumedRecipeIds,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Crea desde entidad de dominio
  factory DailyLogModel.fromEntity(DailyLog entity) {
    return DailyLogModel(
      id: entity.id,
      userId: entity.userId,
      date: entity.date,
      caloriesConsumed: entity.caloriesConsumed,
      proteinConsumed: entity.proteinConsumed,
      carbsConsumed: entity.carbsConsumed,
      fatsConsumed: entity.fatsConsumed,
      caloriesGoal: entity.caloriesGoal,
      proteinGoal: entity.proteinGoal,
      carbsGoal: entity.carbsGoal,
      fatsGoal: entity.fatsGoal,
      consumedRecipeIds: entity.consumedRecipeIds,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}

/// Modelo auxiliar para estadísticas de comidas obtenidas vía RPC
class DailyMealStatModel {
  final MealType mealType;
  final int recipeCount;
  final int totalCalories;
  final int consumedCount;
  final int consumedCalories;

  const DailyMealStatModel({
    required this.mealType,
    required this.recipeCount,
    required this.totalCalories,
    required this.consumedCount,
    required this.consumedCalories,
  });

  factory DailyMealStatModel.fromJson(Map<String, dynamic> json) {
    return DailyMealStatModel(
      mealType: MealType.fromString(json['meal_type'] as String),
      recipeCount: (json['recipe_count'] as num?)?.toInt() ?? 0,
      totalCalories: (json['total_calories'] as num?)?.toInt() ?? 0,
      consumedCount: (json['consumed_count'] as num?)?.toInt() ?? 0,
      consumedCalories:
          (json['consumed_calories'] as num?)?.toInt() ??
          (json['total_calories'] as num?)?.toInt() ??
          0,
    );
  }

  DailyMealStat toEntity() {
    return DailyMealStat(
      mealType: mealType,
      recipeCount: recipeCount,
      totalCalories: totalCalories,
      consumedCount: consumedCount,
      consumedCalories: consumedCalories,
    );
  }
}
