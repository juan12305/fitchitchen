import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/recipe.dart';
import '../entities/user_profile.dart';
import '../entities/recipe_generation_options.dart';

/// Repositorio para operaciones de recetas
abstract class RecipeRepository {
  /// Genera recetas personalizadas usando IA
  Future<Either<Failure, List<Recipe>>> generateRecipes(
    UserProfile profile, {
    RecipeGenerationOptions? options,
  });

  /// Obtiene todas las recetas del usuario
  Future<Either<Failure, List<Recipe>>> getRecipes(String userId);

  /// Obtiene una receta específica por ID
  Future<Either<Failure, Recipe>> getRecipeById(String recipeId);

  /// Elimina una receta
  Future<Either<Failure, void>> deleteRecipe(String recipeId);

  /// Marca/desmarca una receta como favorita
  Future<Either<Failure, void>> toggleFavorite(
    String recipeId,
    bool isFavorite,
  );

  /// Obtiene solo las recetas favoritas del usuario
  Future<Either<Failure, List<Recipe>>> getFavoriteRecipes(String userId);

  /// Obtiene un subconjunto de recetas filtradas por tipo de comida
  Future<Either<Failure, List<Recipe>>> getRecipesByMealType(
    String userId,
    MealType mealType, {
    int limit = 10,
  });
}
