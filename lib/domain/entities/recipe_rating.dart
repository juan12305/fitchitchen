import 'package:equatable/equatable.dart';

/// Representa una valoración de una receta
class RecipeRating extends Equatable {
  final String id;
  final String recipeId;
  final String userId;
  final int rating; // 1-5 estrellas
  final String? comment;
  final DateTime createdAt;

  const RecipeRating({
    required this.id,
    required this.recipeId,
    required this.userId,
    required this.rating,
    this.comment,
    required this.createdAt,
  });

  RecipeRating copyWith({
    String? id,
    String? recipeId,
    String? userId,
    int? rating,
    String? comment,
    DateTime? createdAt,
  }) {
    return RecipeRating(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      userId: userId ?? this.userId,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        recipeId,
        userId,
        rating,
        comment,
        createdAt,
      ];
}

/// Estadísticas de valoración de una receta
class RecipeRatingStats extends Equatable {
  final String recipeId;
  final double averageRating;
  final int totalRatings;
  final Map<int, int> ratingDistribution; // {1: 5, 2: 3, 3: 10, 4: 20, 5: 30}

  const RecipeRatingStats({
    required this.recipeId,
    required this.averageRating,
    required this.totalRatings,
    required this.ratingDistribution,
  });

  @override
  List<Object?> get props => [
        recipeId,
        averageRating,
        totalRatings,
        ratingDistribution,
      ];
}
