import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/recipe.dart';
import '../repositories/recipe_repository.dart';

/// Caso de uso para obtener recetas filtradas por tipo de comida
class GetRecipesByMealType {
  final RecipeRepository repository;

  GetRecipesByMealType(this.repository);

  Future<Either<Failure, List<Recipe>>> call(
    String userId,
    MealType mealType, {
    int limit = 3,
  }) {
    return repository.getRecipesByMealType(userId, mealType, limit: limit);
  }
}
