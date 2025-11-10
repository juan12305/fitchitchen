import 'package:equatable/equatable.dart';

/// Tipos de comida
enum MealType {
  breakfast,
  lunch,
  dinner,
  snack;

  String get displayName {
    switch (this) {
      case MealType.breakfast:
        return 'Desayuno';
      case MealType.lunch:
        return 'Almuerzo';
      case MealType.dinner:
        return 'Cena';
      case MealType.snack:
        return 'Snack';
    }
  }
}

/// Representa un plan de comidas para un día específico
class MealPlan extends Equatable {
  final String id;
  final String userId;
  final DateTime date;
  final MealType mealType;
  final String recipeId;
  final DateTime createdAt;

  const MealPlan({
    required this.id,
    required this.userId,
    required this.date,
    required this.mealType,
    required this.recipeId,
    required this.createdAt,
  });

  MealPlan copyWith({
    String? id,
    String? userId,
    DateTime? date,
    MealType? mealType,
    String? recipeId,
    DateTime? createdAt,
  }) {
    return MealPlan(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      mealType: mealType ?? this.mealType,
      recipeId: recipeId ?? this.recipeId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, userId, date, mealType, recipeId, createdAt];
}
