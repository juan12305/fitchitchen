import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/recipe.dart';
import '../entities/user_profile.dart';
import '../entities/recipe_generation_options.dart';
import '../repositories/recipe_repository.dart';

/// Caso de uso para generar recetas personalizadas
class GenerateRecipes {
  final RecipeRepository repository;

  GenerateRecipes(this.repository);

  Future<Either<Failure, List<Recipe>>> call(
    UserProfile profile, {
    RecipeGenerationOptions? options,
  }) async {
    return await repository.generateRecipes(profile, options: options);
  }
}
