import '../../domain/entities/recipe.dart';

/// Modelo Hive para almacenar recetas localmente (sin code generation)
/// Usa Map<String, dynamic> para almacenamiento flexible
class RecipeHiveModel {
  final String id;
  final String title;
  final List<String> ingredients;
  final List<String> instructions;
  final int calories;
  final String macronutrient;
  final String userId;
  final DateTime createdAt;
  final bool isFavorite;
  final bool isPublic;
  final String? shareCode;
  final int timesShared;
  final MealType mealType;

  RecipeHiveModel({
    required this.id,
    required this.title,
    required this.ingredients,
    required this.instructions,
    required this.calories,
    required this.macronutrient,
    required this.userId,
    required this.createdAt,
    this.isFavorite = false,
    this.isPublic = false,
    this.shareCode,
    this.timesShared = 0,
    this.mealType = MealType.lunch,
  });

  /// Convierte el modelo Hive a entidad de dominio
  Recipe toEntity() {
    return Recipe(
      id: id,
      title: title,
      ingredients: ingredients,
      instructions: instructions,
      calories: calories,
      macronutrient: macronutrient,
      userId: userId,
      createdAt: createdAt,
      isFavorite: isFavorite,
      isPublic: isPublic,
      shareCode: shareCode,
      timesShared: timesShared,
      mealType: mealType,
    );
  }

  /// Crea un modelo Hive desde una entidad de dominio
  factory RecipeHiveModel.fromEntity(Recipe entity) {
    return RecipeHiveModel(
      id: entity.id,
      title: entity.title,
      ingredients: entity.ingredients,
      instructions: entity.instructions,
      calories: entity.calories,
      macronutrient: entity.macronutrient,
      userId: entity.userId,
      createdAt: entity.createdAt,
      isFavorite: entity.isFavorite,
      isPublic: entity.isPublic,
      shareCode: entity.shareCode,
      timesShared: entity.timesShared,
      mealType: entity.mealType,
    );
  }

  /// Convierte a Map para guardar en Hive
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'ingredients': ingredients,
      'instructions': instructions,
      'calories': calories,
      'macronutrient': macronutrient,
      'userId': userId,
      'createdAt': createdAt.toIso8601String(),
      'isFavorite': isFavorite,
      'isPublic': isPublic,
      'shareCode': shareCode,
      'timesShared': timesShared,
      'mealType': mealType.value,
    };
  }

  /// Crea desde Map de Hive
  factory RecipeHiveModel.fromMap(Map<String, dynamic> map) {
    return RecipeHiveModel(
      id: map['id'] as String,
      title: map['title'] as String,
      ingredients: List<String>.from(map['ingredients'] as List),
      instructions: List<String>.from(map['instructions'] as List),
      calories: map['calories'] as int,
      macronutrient: map['macronutrient'] as String,
      userId: map['userId'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      isFavorite: (map['isFavorite'] as bool?) ?? false,
      isPublic: (map['isPublic'] as bool?) ?? false,
      shareCode: map['shareCode'] as String?,
      timesShared: (map['timesShared'] as int?) ?? 0,
      mealType: map['mealType'] != null
          ? MealType.fromString(map['mealType'] as String)
          : MealType.lunch,
    );
  }
}
