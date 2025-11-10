import 'package:equatable/equatable.dart';

/// Tipo de comida
enum MealType {
  breakfast('breakfast', 'Desayuno', '🌅'),
  lunch('lunch', 'Almuerzo', '☀️'),
  dinner('dinner', 'Cena', '🌙'),
  snack('snack', 'Snack', '🍎');

  final String value;
  final String displayName;
  final String emoji;

  const MealType(this.value, this.displayName, this.emoji);

  static MealType fromString(String value) {
    return MealType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => MealType.lunch,
    );
  }
}

/// Representa una receta generada por la IA
class Recipe extends Equatable {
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

  const Recipe({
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

  Recipe copyWith({
    String? id,
    String? title,
    List<String>? ingredients,
    List<String>? instructions,
    int? calories,
    String? macronutrient,
    String? userId,
    DateTime? createdAt,
    bool? isFavorite,
    bool? isPublic,
    String? shareCode,
    int? timesShared,
    MealType? mealType,
  }) {
    return Recipe(
      id: id ?? this.id,
      title: title ?? this.title,
      ingredients: ingredients ?? this.ingredients,
      instructions: instructions ?? this.instructions,
      calories: calories ?? this.calories,
      macronutrient: macronutrient ?? this.macronutrient,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      isFavorite: isFavorite ?? this.isFavorite,
      isPublic: isPublic ?? this.isPublic,
      shareCode: shareCode ?? this.shareCode,
      timesShared: timesShared ?? this.timesShared,
      mealType: mealType ?? this.mealType,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        ingredients,
        instructions,
        calories,
        macronutrient,
        userId,
        createdAt,
        isFavorite,
        isPublic,
        shareCode,
        timesShared,
        mealType,
      ];
}
